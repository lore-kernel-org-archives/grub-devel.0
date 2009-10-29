Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1N3M2F-0000Ye-Jv
	for mharc-grub-devel@gnu.org; Wed, 28 Oct 2009 23:50:51 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1N3M2E-0000YD-K0
	for grub-devel@gnu.org; Wed, 28 Oct 2009 23:50:50 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1N3M2D-0000Xu-Ug
	for grub-devel@gnu.org; Wed, 28 Oct 2009 23:50:50 -0400
Received: from [199.232.76.173] (port=40944 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1N3M2D-0000Xr-Oo
	for grub-devel@gnu.org; Wed, 28 Oct 2009 23:50:49 -0400
Received: from fg-out-1718.google.com ([72.14.220.157]:43723)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <richardvoigt@gmail.com>) id 1N3M2D-0005dH-BK
	for grub-devel@gnu.org; Wed, 28 Oct 2009 23:50:49 -0400
Received: by fg-out-1718.google.com with SMTP id 16so78773fgg.12
	for <grub-devel@gnu.org>; Wed, 28 Oct 2009 20:50:47 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=ibm1C4x2KP1k+iB+XhIwK0EwfTdYpaeX2FXxuJc/B0U=;
	b=CKvu9asKkpltVzMD9FU09esBsvEdPnDZo926yPfJRP8U+j+ck17T9d2GYvz+fhwwcV
	wpTMkricArGuPUywlMHxoQO0Dm1YNhorENU5m8LBaEGernkAupUIh4WA5kM/8+vt301R
	5pNkjqrgblo662OKS6yQ+ExwEAtiHcQRZCf6g=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=maQ4JCuOn2N9qSOYquZLtEOoO8KVMGn7AIueTG0zR9/f08aX6LQp/3g7o5AQfOF4jk
	y7gBQuUzsiuSa9TyoJFihnngcKgksa0DGpuV7r5/4g5Xyuy7HIPUxIqKIwt1K0WXshTd
	3vJtItrwFMGr8Q3uoCPb9n52mu9OLumVhfQ2I=
MIME-Version: 1.0
Received: by 10.239.145.13 with SMTP id q13mr932684hba.125.1256788247506; Wed, 
	28 Oct 2009 20:50:47 -0700 (PDT)
In-Reply-To: <4AE86AF8.1060000@gmail.com>
References: <4AE7A573.4030002@gmail.com>
	<a5d587fb0910280434l2f436fbfo9c6e01f86f0ba57@mail.gmail.com>
	<4AE86AF8.1060000@gmail.com>
Date: Wed, 28 Oct 2009 22:50:47 -0500
Message-ID: <2e59e6970910282050q1c32db0fwea76d447cfe610d6@mail.gmail.com>
From: "richardvoigt@gmail.com" <richardvoigt@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: grub-1.97
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GRUB 2 <grub-devel@gnu.org>
List-Id: The development of GRUB 2 <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 29 Oct 2009 03:50:50 -0000

On Wed, Oct 28, 2009 at 11:02 AM, Bruce Dubbs <bruce.dubbs@gmail.com> wrote=
:
> Michal Suchanek wrote:
>>
>> 2009/10/28 Bruce Dubbs <bruce.dubbs@gmail.com>:
>
>>> I'd also like to make a comment. =C2=A0It may be useful if you split up=
 the
>>> build
>>> into subdirectories by component. =C2=A0When I extracted the tarball, t=
here
>>> were
>>> 57 files/directories in the top of the build tree. =C2=A0After configur=
e it
>>> was
>>> 64. =C2=A0So far so good. =C2=A0However, after make it was over 2400 fi=
les, many
>>> with
>>> very long file names. =C2=A0This makes it almost impossible to navigate=
 form
>>> the
>>> command line, even on a very big screen. =C2=A0If you split it up, you =
could
>>> also
>>> shorten the filenames. =C2=A0I would think that would be an advantage t=
o
>>> encourage programmers to read the code and contribute to the project.
>>>
>>
>> I guess it's meant to be used like this:
>>
>> tar -jxvf grub-version.tar.bz2
>> cd grub-version
>> mkdir build
>> cd build
>> ../configure./configure --prefix=3D/usr \
>
> =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0--sysconfdir=3D/etc \
> =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0--disable-largefile =C2=A0 =C2=
=A0 \
> =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0--disable-grub-emu =C2=A0 =C2=A0=
 =C2=A0\
> =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0--disable-grub-emu-usb =C2=A0\
> =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0--disable-grub-fstest =C2=A0 \
> =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0--disable-efiemu --prefix=3D/som=
e_prefix --options
>>
>> make
>> make install
>
> Yes, that is exactly what we are doing. =C2=A0Right now the configure lin=
e is

Not "exactly", and the difference is important.Michal suggested
running "../configure" with a double-dot meaning parent directory.
Your line has only a single dot, meaning current directory.  As a
result your files are all mixed together instead of separated as
intended.

>
> ./configure --prefix=3D/usr =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 \
> =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0--sysconfdir=3D/etc =C2=A0 =C2=
=A0 =C2=A0 \
> =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0--disable-largefile =C2=A0 =C2=
=A0 \
> =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0--disable-grub-emu =C2=A0 =C2=A0=
 =C2=A0\
> =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0--disable-grub-emu-usb =C2=A0\
> =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0--disable-grub-fstest =C2=A0 \
> =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0--disable-efiemu


