Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Pa62z-0003EX-OI
	for mharc-grub-devel@gnu.org; Tue, 04 Jan 2011 07:31:29 -0500
Received: from [140.186.70.92] (port=58366 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Pa62u-0002vl-Rl
	for grub-devel@gnu.org; Tue, 04 Jan 2011 07:31:27 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <bvk.groups@gmail.com>) id 1Pa62q-0004Ls-2j
	for grub-devel@gnu.org; Tue, 04 Jan 2011 07:31:21 -0500
Received: from mail-wy0-f169.google.com ([74.125.82.169]:33329)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <bvk.groups@gmail.com>) id 1Pa62p-0004LV-UY
	for grub-devel@gnu.org; Tue, 04 Jan 2011 07:31:20 -0500
Received: by wyj26 with SMTP id 26so14862768wyj.0
	for <grub-devel@gnu.org>; Tue, 04 Jan 2011 04:31:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:mime-version:received:in-reply-to
	:references:from:date:message-id:subject:to:content-type
	:content-transfer-encoding;
	bh=c10BOZ1PdrtYvOxzS8ek7lE3uye7hYiN8IU9Zx/mYWw=;
	b=G05XboMYIsKjzA0BmZLAn7krU5ye6XLHYejvuwYrGKM/W9BQOvLkdEjNYKZiO3LKhp
	3VmPNUX89BPEbybphDfgrOft+NDZU7o+sAYklyYJh/Kbt/vab0A0IzHXKJI9U5vzh47y
	px1flua7bqWP0HkwH5I8gL/pwk3xm7N4Iy/EU=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:from:date:message-id:subject:to
	:content-type:content-transfer-encoding;
	b=xQY3sqYEv3he2BXtIQwgiKy4PWDdH2spwFHRuAkcHh2M7Cu1WscGCXm8K3o9omc1oC
	HxC+S8RaD4kkZvWOWMGZ3XKc+VnvMXsjgsyZGaFuMk2WInyqtatF2K9vTy+UYrovD+ZH
	qrcp21br7imWvVqzfGqjtwVZQUIltdJSQ6JOI=
Received: by 10.227.143.18 with SMTP id s18mr12199359wbu.98.1294144278321;
	Tue, 04 Jan 2011 04:31:18 -0800 (PST)
MIME-Version: 1.0
Received: by 10.227.154.82 with HTTP; Tue, 4 Jan 2011 04:30:57 -0800 (PST)
In-Reply-To: <20110104104626.GA15515@riva.ucam.org>
References: <AANLkTikkfMzdQ+dwo1cAWDV8ApGXv+=1O0y5ZVeNVsDC@mail.gmail.com>
	<20110104104626.GA15515@riva.ucam.org>
From: BVK Chaitanya <bvk.groups@gmail.com>
Date: Tue, 4 Jan 2011 18:00:57 +0530
Message-ID: <AANLkTinhhm_=LhT7kbFxq044NDF5AWiJz5mszJii-n9q@mail.gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Regarding ENV variable
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 04 Jan 2011 12:31:27 -0000

No, it is working as expected already; that is below code should
execute echo command and print "foo" already.

set cmd=3D"echo foo"
$cmd


Gnanasekar, what is your grub version?  Please try with latest bzr version.



bvk.chaitanya



On Tue, Jan 4, 2011 at 4:16 PM, Colin Watson <cjwatson@ubuntu.com> wrote:
> On Mon, Jan 03, 2011 at 07:08:51PM +0530, Gnanasekar Loganathan wrote:
>> i'm setting environment variable by set mycmd=3D"knetbsd netbsd.g"
>>
>> if call my own command, end up with no argument error.
>> grub> myboot $mycmd
>> myboot: usage knetbsd <filename>
>>
>> if do echo $mycmd, getting the correct string
>> grub> echo $mycmd
>> knetbsd netbsd.g
>>
>> if i directly run, throw unknown command
>> grub>$mycmd
>> error: unknown command `knetbsd netbsd.g'.
>>
>> How do i pass 2 arguments from single env variable or how to run the
>> env as command?
>
> I don't think this is possible right now. =A0We would need to have some
> equivalent of the shell 'eval' builtin. =A0The underlying pieces are
> present (e.g. grub_script_execute_sourcecode) but aren't exposed in the
> GRUB scripting interface.
>
> If you aren't able to add this extension to GRUB script yourself and
> propose a patch, I suggest reworking your code in some other form.
>
> --
> Colin Watson =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =
=A0 =A0 =A0 =A0 [cjwatson@ubuntu.com]
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>

