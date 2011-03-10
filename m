Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Pxpg2-00067v-BJ
	for mharc-grub-devel@gnu.org; Thu, 10 Mar 2011 18:53:54 -0500
Received: from [140.186.70.92] (port=36089 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Pxpfu-00065O-V6
	for Grub-devel@gnu.org; Thu, 10 Mar 2011 18:53:51 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <jackie.craig.sparks@gmail.com>) id 1Pxpfm-0004z5-OE
	for Grub-devel@gnu.org; Thu, 10 Mar 2011 18:53:41 -0500
Received: from mail-iw0-f169.google.com ([209.85.214.169]:44692)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <jackie.craig.sparks@gmail.com>) id 1Pxpfm-0004z0-Cw
	for Grub-devel@gnu.org; Thu, 10 Mar 2011 18:53:38 -0500
Received: by iwl42 with SMTP id 42so2787369iwl.0
	for <Grub-devel@gnu.org>; Thu, 10 Mar 2011 15:53:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:in-reply-to:references:date
	:message-id:subject:from:to:content-type;
	bh=GVnFZZBp9N0TpUa6buERBUgPftEiSI/UDlAAvHB2zDs=;
	b=T+MnAY8+vbNx8/EBsbT8qVm51sQDuHZcpI2UQr20zT11ZsS/tRrgivVY91FQlgKeLw
	Bw0EGeoaKk+fJ3avAV038MT2FTLzhHVZOUpcTIrvlZ6PJQIqgsSwIj2EOXtNzmgJuQTP
	FNJIiwVxqDiXRF+OW6hX9Am7CHpcW3BNdyhzE=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=qSKmx4SNX6VZTZh1phAo3+dxnLf9W4cPd+RLW5bmVJXluZhJkzX536TMJi4VeSY0nJ
	fkTkIoCuvXoraKzfOIjhZ2OtfLlwxu0nSUdouoB4FtQJZiOzEEPornW2APsf8x/EuQsN
	A8W32L7I9CuAvj6jkn6U7/EBNoznk1EdUXTmk=
MIME-Version: 1.0
Received: by 10.43.54.133 with SMTP id vu5mr6306207icb.36.1299801217406; Thu,
	10 Mar 2011 15:53:37 -0800 (PST)
Received: by 10.231.213.130 with HTTP; Thu, 10 Mar 2011 15:53:37 -0800 (PST)
In-Reply-To: <AANLkTi=xPZcBL+-0C92wjkv1-O_DGOBB6vR3jwhfHdfF@mail.gmail.com>
References: <AANLkTimHHeT60QS=KpUv-6Un=jCKeQjhzOxE6qbE8VnQ@mail.gmail.com>
	<AANLkTi=xPZcBL+-0C92wjkv1-O_DGOBB6vR3jwhfHdfF@mail.gmail.com>
Date: Thu, 10 Mar 2011 16:53:37 -0700
Message-ID: <AANLkTinwOJt42Oe6k5SvNpqjMFe1_Nn8nYZM1Wu1zko7@mail.gmail.com>
From: Craig Sparks <jackie.craig.sparks@gmail.com>
To: Miguel Landaeta <nomadium@gmail.com>, Grub-devel@gnu.org
Content-Type: text/plain; charset=ISO-8859-1
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Received-From: 209.85.214.169
Cc: 
Subject: Re: luks and grub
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
X-List-Received-Date: Thu, 10 Mar 2011 23:53:52 -0000

bzr checkout http://michael.gorven.za.net/bzr/grub/luks3

On Thu, Mar 10, 2011 at 11:48 AM, Miguel Landaeta <nomadium@gmail.com> wrote:
> On Thu, Mar 10, 2011 at 12:46 AM, Craig Sparkshttp://michael.gorven.za.net/bzr/grub/luks
> <jackie.craig.sparks@gmail.com> wrote:
>> Iv been trying to work with micael gorvens luks patches. Has anyone
>> had any experience with this? I got his bazaar version of luks3 to
>> build but now Im stuck on how to actually install it. There is zero
>> documentation provided inside the bazaar directory. Help please?
>
> Just curiosity, where is located their code nowadays?
>
> --
> Miguel Landaeta, nomadium at gmail.com
> secure email with PGP 0x7D8967E9 available at http://keyserver.pgp.com/
> "Faith means not wanting to know what is true." -- Nietzsche
>



-- 
-
Jackie *"Craig"* Sparks - *"Focus on Solutions not Problems"*
Email0: Jackie.Craig.Sparks@gmail.com

http://chunkhost.com/r/getachunk - Support my VPS host sign up now
http://www.sparkscomm.com
http://sparkscomm.com/wordpress/resume
http://www.facebook.com/profile.php?ref=profile&id=100000140654932
https://www.scriptlance.com/cgi-bin/freelancers/feedback.cgi?p=rwtskraps
http://twitter.com/#!/skraps_foo
http://skraps.pastebin.com

-----BEGIN PGP PUBLIC KEY BLOCK-----
Version: GnuPG v1.4.10 (GNU/Linux)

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
VPd1isDqohZq35dMK3SYoOzH
=NjkE
-----END PGP PUBLIC KEY BLOCK-----

