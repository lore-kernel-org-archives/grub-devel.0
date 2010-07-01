Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OUIYb-00081r-Fw
	for mharc-grub-devel@gnu.org; Thu, 01 Jul 2010 08:07:53 -0400
Received: from [140.186.70.92] (port=50114 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OUIYA-0007mN-NX
	for grub-devel@gnu.org; Thu, 01 Jul 2010 08:07:50 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <groknok@gmail.com>) id 1OUIXs-0007Fn-9b
	for grub-devel@gnu.org; Thu, 01 Jul 2010 08:07:10 -0400
Received: from mail-gy0-f169.google.com ([209.85.160.169]:49002)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <groknok@gmail.com>) id 1OUIXs-0007FU-7N
	for grub-devel@gnu.org; Thu, 01 Jul 2010 08:07:08 -0400
Received: by gyf1 with SMTP id 1so1330489gyf.0
	for <grub-devel@gnu.org>; Thu, 01 Jul 2010 05:07:07 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:received:in-reply-to
	:references:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=H/b8zSdI1JSlsNLDTIYA4DtK44SbduFjrca3JJcoz6Q=;
	b=YLHfu4IiAYud3AIM+p5zfm1a7TYcjJBSdBMdkMBOfRt81/15FcG1m7radcWVYGnRIG
	+cEtjBJBDyTws5oBqTkB78xgzoRnfN0kXNC7YNHreTOd/iLEzLdxn9qJnCEGjMjJF26U
	Jt0n2PvAeNOgZqe3GpMQd3f1NNImIZywApaew=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=BkSgVTqra0ZuB7ggDPm2684NzIoRT9eBZSduC9S2EkCzM2tr0oZonGdk6LRSM+h9QV
	voFLR4DTnM3r10vSA/gYvuCvHU/xLVb9tFmYvXcqnrNnrvacvAUTZ1cs45/7Jikeo99e
	oJM2+nTwFaXszESXf8NHjzpDjuvY+mjMkU52E=
MIME-Version: 1.0
Received: by 10.229.235.204 with SMTP id kh12mr6118173qcb.191.1277986026920; 
	Thu, 01 Jul 2010 05:07:06 -0700 (PDT)
Received: by 10.229.25.203 with HTTP; Thu, 1 Jul 2010 05:07:06 -0700 (PDT)
In-Reply-To: <20100628170210.GD21862@riva.ucam.org>
References: <841040.37429.qm@web24906.mail.ird.yahoo.com>
	<AANLkTinWUiNSbqv8RPr9cAHLxLf5nkz4Ctm-0C0YcMfI@mail.gmail.com>
	<20100628170210.GD21862@riva.ucam.org>
Date: Thu, 1 Jul 2010 13:07:06 +0100
Message-ID: <AANLkTim-fQ6FxQEV3UfbqpNPvTWw5bCH8bvbAOobQ5QS@mail.gmail.com>
From: Piscium <groknok@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=windows-1252
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] Support Fedora 13 initrd filenames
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
X-List-Received-Date: Thu, 01 Jul 2010 12:07:50 -0000

On 28 June 2010 18:02, Colin Watson <cjwatson@ubuntu.com> wrote:
> On Wed, Jun 23, 2010 at 08:00:27PM +0100, Piscium wrote:
>> It would be good also to boot Fedora partitions that lack Grub. In
>> order to do that (with initrd) I have modified 90fallback, a file from
>> os-prober v. 1.38. I am attaching the original file and a patch file.
>> My changes were few: I added one line, changed another and added one
>> comment line.
>
> I applied this to os-prober's revision control system today. =A0Thanks!

Thanks.

>> I am not sure where upstream for os-prober is. I downloaded 1.38 from
>> Debian Sid. So if this is not the right mailing list to propose
>> changes to os-prober, please let me know where I should go.
>
> os-prober is maintained as part of the debian-installer project. =A0Pleas=
e
> file bugs about it on the os-prober package in Debian.

I was wondering, what is the status of os-prober vis=96=E0=96vis grub2? Is
it a required package or optional package? Is it considered part of
grub2 or is it an external package?

>
>> Note that there have been other requests for changes to this same
>> file. For example, see this:
>> https://bugs.launchpad.net/ubuntu/+source/os-prober/+bug/420900
>
> I've arranged for that bug to be closed once this change reaches Ubuntu.
>
> Regards,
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

