Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MuSPT-0003se-Ut
	for mharc-grub-devel@gnu.org; Sun, 04 Oct 2009 10:50:04 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MuSPS-0003r7-3e
	for grub-devel@gnu.org; Sun, 04 Oct 2009 10:50:02 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MuSPN-0003oP-Du
	for grub-devel@gnu.org; Sun, 04 Oct 2009 10:50:01 -0400
Received: from [199.232.76.173] (port=53090 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MuSPN-0003oL-6B
	for grub-devel@gnu.org; Sun, 04 Oct 2009 10:49:57 -0400
Received: from mail-px0-f202.google.com ([209.85.216.202]:60050)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1MuSPM-00088b-Q3
	for grub-devel@gnu.org; Sun, 04 Oct 2009 10:49:56 -0400
Received: by pxi40 with SMTP id 40so2532419pxi.24
	for <grub-devel@gnu.org>; Sun, 04 Oct 2009 07:49:55 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=NGM2RM8Jvy+vcgMvLAZGLmOIxAp8C5yFmpOfNtZHcu8=;
	b=rWIwz1DWbZxyRC8On3vCc+dZhciFSMcgoxyGks9gkOxK4Lo6WSIhEZ2vVBFvMNooex
	s6iaDkGb+AcQP1cMUaFsXWAissL3zJsc7V2bmTa7uE0tc/SzPdD1WvpZZv7deDFf++Q4
	ZnxdhhmvyKXyrCsoLjXKj0PsLyMYBN6VyruUM=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=mOssZO0QEPZJT/GAehlSg4zCcZb8ySb2ePt2ef3q30CpOhK0QBwLHW1u9gZbMX+LQ/
	xXSuXFLGiB0Oqfzx2MNGcxnvQaFazYXF8V9aL1OfRLeG50o6pN8Zvxvwomd4eGOAfPVL
	fLhA1ayG8gEGHsAwEYQS1ZgVbq0P1ZANHsCcg=
MIME-Version: 1.0
Received: by 10.140.177.3 with SMTP id z3mr841744rve.127.1254667795452; Sun, 
	04 Oct 2009 07:49:55 -0700 (PDT)
In-Reply-To: <4AC8B4F1.8030306@zbh.uni-hamburg.de>
References: <4AB65A8C.9020809@zbh.uni-hamburg.de>
	<ca0f59980909270811s65329138p582754540f5c5903@mail.gmail.com>
	<4ABF884F.2080502@zbh.uni-hamburg.de>
	<ca0f59980909271139l166097d9vaa50ea2ceabc6971@mail.gmail.com>
	<4ABFB39E.8020105@zbh.uni-hamburg.de>
	<4AC7A1A8.6080901@zbh.uni-hamburg.de>
	<ca0f59980910031317u58bced91y1331165aaaf7cc93@mail.gmail.com>
	<4AC7BA2D.20106@zbh.uni-hamburg.de>
	<48f46e890910031958u6f91e482t3bbad03bdd327257@mail.gmail.com>
	<4AC8B4F1.8030306@zbh.uni-hamburg.de>
Date: Sun, 4 Oct 2009 22:49:55 +0800
Message-ID: <ca0f59980910040749y1a71473ev4c7537c82924fba5@mail.gmail.com>
From: Bean <bean123ch@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Macbook, Efi, Display mode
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
X-List-Received-Date: Sun, 04 Oct 2009 14:50:02 -0000

On Sun, Oct 4, 2009 at 10:45 PM, Stefan Bienert
<bienert@zbh.uni-hamburg.de> wrote:
> Peter Cros wrote:
>> There is a grub.efi binary with the double buffering fix and menutest =
=A0from
>> Bean here on Ubuntuforms.org apple mac subforum thread
>>
>> grub2 EFI boot loader internal/external booting post #1054
>>
>> http://ubuntuforums.org/showpost.php?p=3D8034856&postcount=3D1054
>>
>>
>
> OK, I tried that, but only with little success.
> I get a very distorted screen on boot. And iThis seems not to depend on
> whether I pull in the 'menu' stuff mentiod in the ubuntuforum thread or
> not. But at least the system stays in a bootable state and I get a sort
> of graphical term ;-)

Hi,

What's your video card, intel or nvidia ?

--=20
Bean

gitgrub home: http://github.com/grub/grub/
my fork page: http://github.com/bean123/grub/


