Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1SO4Y1-00020W-FL
	for mharc-grub-devel@gnu.org; Sat, 28 Apr 2012 06:06:37 -0400
Received: from eggs.gnu.org ([208.118.235.92]:60862)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <bean123ch@gmail.com>) id 1SO4Xz-0001zs-A8
	for grub-devel@gnu.org; Sat, 28 Apr 2012 06:06:36 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <bean123ch@gmail.com>) id 1SO4Xx-0006ug-HW
	for grub-devel@gnu.org; Sat, 28 Apr 2012 06:06:34 -0400
Received: from mail-qa0-f48.google.com ([209.85.216.48]:61441)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <bean123ch@gmail.com>) id 1SO4Xx-0006uM-BF
	for grub-devel@gnu.org; Sat, 28 Apr 2012 06:06:33 -0400
Received: by qady23 with SMTP id y23so870389qad.0
	for <grub-devel@gnu.org>; Sat, 28 Apr 2012 03:06:31 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	bh=0SZ7h0c04pD01rHfXzngGATuxndvXhdGqdEHNpu4og8=;
	b=XONKRIaAUHNWgGK+XYpbmzUt4HblSqwohZluQs9cAHdxjEH3nhd/37zmYmWCvuNL+c
	BkW1gIPXUFDWMVCXlMR7vnNIXtVC2cLDFU4c/V+Bh3BFOc0MxriGu53+0ovHJzr9Il+Z
	aE2jnaJSGUlnRsxKNT8Uwx+2cSiWYXwJtnsdgBNqZnN6Bgx6REsOdxk2uhXZrz+/Dr3j
	oYxPO+5h3ACy6M/4EyvHtAszces8D+5eB+HocEnr5dmGxc3/+XK4lkrPVLUG6jI7XnBY
	XbkJh9/q77fqdRb52/GjpixLS9EHfL9Jb1t8LH10Tj8uM86hKmRw/uxJt3zLo/68E4Hb
	LpJw==
MIME-Version: 1.0
Received: by 10.224.87.67 with SMTP id v3mr4194622qal.32.1335607590942; Sat,
	28 Apr 2012 03:06:30 -0700 (PDT)
Received: by 10.229.35.9 with HTTP; Sat, 28 Apr 2012 03:06:30 -0700 (PDT)
In-Reply-To: <4F9B0212.9090407@gmail.com>
References: <CAO1Q+jcf-aQZ704GCoJYvWnM3gyssB9aZwtnRJWEp4VC8T3W3A@mail.gmail.com>
	<4F9AE72D.5010800@gmail.com> <4F9B0212.9090407@gmail.com>
Date: Sat, 28 Apr 2012 18:06:30 +0800
Message-ID: <CAF-6-Q2f-QC8kVco=e-X-ABKJYnyB4TrgXK2DEgBSF63z2CbaA@mail.gmail.com>
Subject: Re: ReiserFS reading performance patch
From: Bean <bean123ch@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 209.85.216.48
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sat, 28 Apr 2012 10:06:36 -0000

2012/4/28 Vladimir '=CF=86-coder/phcoder' Serbinenko <phcoder@gmail.com>:
> On 27.04.2012 20:36, Vladimir '=CF=86-coder/phcoder' Serbinenko wrote:
>> On 27.04.2012 16:05, Albert Zeyer wrote:
>>> * Write a simplified compile.py script.
>> We don't have any compile.py.
>>> * Remove nested functions. They don't work on Mac because of stack
>>> execution protection.
>> It can be disabled. It's Apple fault for not allowing to disable it
>> selectively. Replacing nested functions is possible if done properly but
>> the "let's make it all static" is wrong and will create problems with
>> recursion, i.a. with nested partitions.
> And actually nested functions don't matter. What does are trampolines
> and they are only emitted it nested functions access local variables of
> parent and not inlined.

Hi,

I think mac is not alone, netbsd uses non-executable stack and heap as
well. Anyway, lower system security just to run an application does
seem a little undesirable.

I once wrote a small framework to get rid of the nasty trampolines, for exa=
mple:

#define DEFINE_CLOSURE struct __closure_struct {
#define DEFINE_CLOSURE_END } __closure_data;
#define CLOSURE_TYPE void *__closure
#define CLOSURE __closure
#define CLOSURE_DATA &__closure_data
#define USE_CLOSURE struct __closure_struct *__closure_p =3D __closure;
#define UNUSED_CLOSURE (void) __closure;
#define _C(a) __closure_p-> a
#define _D(a) __closure_data. a

typedef int (*callback)(int a, int b, int c, int d, CLOSURE_TYPE);

int func1(callback cb, CLOSURE_TYPE)
{
  return cb(1, 2, 3, 4, CLOSURE) + 1;
}

int func2(int _p1)
{
DEFINE_CLOSURE
  int p1;
  int p2;
DEFINE_CLOSURE_END

  auto int cb(int a, int b, int c, int d, CLOSURE_TYPE);

  int cb(int a, int b, int c, int d, CLOSURE_TYPE)
  {
    USE_CLOSURE
    return _C(p1) + _C(p2) + a + b + c + d;
  }

  _D(p1) =3D _p1;
  _D(p2) =3D 1;
  return func1(cb, CLOSURE_DATA);
}

--=20
Best wishes
Bean

