import os
import django

os.environ.setdefault('DJANGO_SETTINGS_MODULE', 'drf_shopping.settings')
django.setup()

from django.contrib.auth import get_user_model

User = get_user_model()

def reset_all_passwords(new_password='123456'):
    """重置所有用户的密码"""
    users = User.objects.all()
    
    print(f"🔄 开始重置 {users.count()} 个用户的密码...\n")
    
    for user in users:
        user.set_password(new_password)
        user.save()
        print(f"✅ 用户 {user.username} 的密码已重置为: {new_password}")
    
    print(f"\n✨ 所有用户密码重置完成！")
    print(f"📝 统一密码: {new_password}")
    print(f"\n🔑 现在可以使用以下凭据登录:")
    print(f"   用户名: 任意用户名")
    print(f"   密码: {new_password}")

if __name__ == '__main__':
    reset_all_passwords()
