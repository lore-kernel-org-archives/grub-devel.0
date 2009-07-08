Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MOZCw-0002iM-VH
	for mharc-grub-devel@gnu.org; Wed, 08 Jul 2009 11:37:18 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MOZCv-0002ez-5X
	for grub-devel@gnu.org; Wed, 08 Jul 2009 11:37:17 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MOZCq-0002WJ-Dv
	for grub-devel@gnu.org; Wed, 08 Jul 2009 11:37:16 -0400
Received: from [199.232.76.173] (port=50430 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MOZCq-0002W4-AL
	for grub-devel@gnu.org; Wed, 08 Jul 2009 11:37:12 -0400
Received: from mail-px0-f200.google.com ([209.85.216.200]:47083)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1MOZCp-0007uW-Rk
	for grub-devel@gnu.org; Wed, 08 Jul 2009 11:37:12 -0400
Received: by pxi38 with SMTP id 38so3980011pxi.14
	for <grub-devel@gnu.org>; Wed, 08 Jul 2009 08:37:10 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=n1BZTz3MEa0EH4TwUpwPl7G9+6aUIZf6fpJdwJm21bk=;
	b=pICdE04Wa+HGhV6bfBL4mFUe5k7+qd5nyOuNErUhecvYq/iGLl1k/EKliHSQp6Etm1
	7Qculo2N1ku89Iuwp7bnb8z2M6sAnq52lVQnlKBXy0lrtP335jieLp+gT/Rwv0KI34nv
	l8Qyi7Y9oFk47tW1T7jydDiXHnmPtuUVHEttQ=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=TsA26MMSU1ndQhrp4XMYFiaZSEI5GkBC/UY1089cjjAybOSaXOWBpkl/g5YjhW+Mcn
	kvjD+H5sCWingEw1jIOhC2JFoXwKi+s/mgi5zqI3YBfE3/JRxBZD11q/u/KtTqV06nZ8
	nm/1jE0W20XV2AnkFz7FeSoyiurxURD5JYcDA=
MIME-Version: 1.0
Received: by 10.115.23.19 with SMTP id a19mr11527028waj.49.1247067430446; Wed, 
	08 Jul 2009 08:37:10 -0700 (PDT)
In-Reply-To: <87ws6jntc3.fsf@xs4all.nl>
References: <ca0f59980907080431v15d9e136t3c8d82f9592f1b5b@mail.gmail.com>
	<87ws6jntc3.fsf@xs4all.nl>
Date: Wed, 8 Jul 2009 23:37:10 +0800
Message-ID: <ca0f59980907080837u2d940669p74610a44e726cea8@mail.gmail.com>
From: Bean <bean123ch@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [RFC] New object format for grub2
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
X-List-Received-Date: Wed, 08 Jul 2009 15:37:17 -0000

On Wed, Jul 8, 2009 at 10:27 PM, Marco Gerards<mgerards@xs4all.nl> wrote:
> Hi,
>
> Bean <bean123ch@gmail.com> writes:
>
>> Why another format ? Here are some reason:
>>
>> The current object format is ELF. Most unix based os use ELF as native
>> object format, but there are minor difference, and gcc may add extra
>> segment which is of no use for grub. Mingw/cygwin uses PE, and we need
>> to convert it to ELF. Platform like OSX also requires special
>> treatment. All these make the build system complicated, so we might
>> just use an unified format specific to grub.
>>
>> The ELF format is designed to be compatible with many system, it's
>> neither compact nor easy to parse. If we invent a new format, we
>> should make it simple.
>
> There is another problem with this: the maintainance burden. =A0People
> know ELF, we have ELF and people will know ELF in the future.
> Furthermore, as far as I am concerned, GNU/Linux is our main
> platform. =A0I do not mind supporting windows or so and we can support
> it in a sane way, but changing our binary formats for it is one step
> too far for me...

Hi,

An important issue to consider is the size of kernel. As of now,
core.img is approaching the upper limit. And the size of ELF header is
quite significant. For example, the size of hello.mod is 1132, but the
actually code is only 120 !  Also, the size of dynamic loader is quite
big, about 3K, which is the fourth largest part in the kernel, right
after misc, startup and symlist.

And with customized format, it's easier to implement features like
library, which can help to reduce kernel size further.

--=20
Bean


