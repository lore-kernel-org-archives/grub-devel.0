Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1PkE2d-00057v-K4
	for mharc-grub-devel@gnu.org; Tue, 01 Feb 2011 06:04:59 -0500
Received: from [140.186.70.92] (port=51492 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1PkE2Y-00056O-Gd
	for grub-devel@gnu.org; Tue, 01 Feb 2011 06:04:55 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <hramrach@gmail.com>) id 1PkE2W-0007V2-Nl
	for grub-devel@gnu.org; Tue, 01 Feb 2011 06:04:53 -0500
Received: from mail-ww0-f49.google.com ([74.125.82.49]:61880)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <hramrach@gmail.com>) id 1PkE2W-0007Ur-Im
	for grub-devel@gnu.org; Tue, 01 Feb 2011 06:04:52 -0500
Received: by wwb17 with SMTP id 17so7004849wwb.30
	for <grub-devel@gnu.org>; Tue, 01 Feb 2011 03:04:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:sender:in-reply-to:references:from
	:date:x-google-sender-auth:message-id:subject:to:cc:content-type
	:content-transfer-encoding;
	bh=NQkHF4g/O1YMXVRpmDc6pHPs8BCdO3VHNpP888mgQ8o=;
	b=NVBC1T0VGOui2U6EvTqd/NctIyWsrTAi/cjCAnY1tjNf/yQ1lNSEdg61rTlKKijaBp
	W2MG5tnKcNWBLUVPFsEjegSFmbyHENfFE7YdultsoXtEm3X+eoCdCWIBAUCwCunF1DMM
	jTKOhisfZQ/Ds5vYhnclBoyXvKdwj4N6YTxIQ=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:sender:in-reply-to:references:from:date
	:x-google-sender-auth:message-id:subject:to:cc:content-type
	:content-transfer-encoding;
	b=dwkIuo3Y+zBD4OUWwTHCsCyIrDtk4i+9bYte6T4y/yHaQAl8N0/CWJoU4cxKXxt5RQ
	rjZEitpMlknl9nG/jaLuydbNuPeAzNuw1X4XqfHGiXf2q2qpysqRHN2O+98kIa2cjSRm
	JuWleOSA4pNy+bjlU3VFyxUeEAjFJUDNseMnI=
Received: by 10.216.242.136 with SMTP id i8mr7160048wer.19.1296558291339; Tue,
	01 Feb 2011 03:04:51 -0800 (PST)
MIME-Version: 1.0
Sender: hramrach@gmail.com
Received: by 10.216.244.7 with HTTP; Tue, 1 Feb 2011 03:04:30 -0800 (PST)
In-Reply-To: <4D47627A.1080509@cfl.rr.com>
References: <4CF55680.5010703@cfl.rr.com>
	<20101201092508.7023f974@notabene.brown>
	<4CF81A16.2010606@cfl.rr.com> <20101203123615.6edce071@notabene.brown>
	<4CF860EB.7010005@cfl.rr.com> <20101209094354.4c6aaa93@notabene.brown>
	<4D01328D.9050503@cfl.rr.com> <4D46E6D7.2000205@cfl.rr.com>
	<20110131170349.GR343@caffeine.csclub.uwaterloo.ca>
	<4D470BCF.20508@cfl.rr.com>
	<20110131221252.GT343@caffeine.csclub.uwaterloo.ca>
	<4D47627A.1080509@cfl.rr.com>
From: Michal Suchanek <hramrach@centrum.cz>
Date: Tue, 1 Feb 2011 12:04:30 +0100
X-Google-Sender-Auth: TgRlbpfvmGrC6TG5YK1I1E8aS6Y
Message-ID: <AANLkTikt22h=tSKYqotrU+6yj70Uc5592w0JVp0LvCa1@mail.gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Received-From: 74.125.82.49
Cc: Neil Brown <neilb@suse.de>, linux-raid@vger.kernel.org,
	John Sheu <john.sheu@gmail.com>,
	Lennart Sorensen <lsorense@csclub.uwaterloo.ca>
Subject: Re: Software RAID and Fakeraid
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
X-List-Received-Date: Tue, 01 Feb 2011 11:04:56 -0000

On 1 February 2011 02:31, Phillip Susi <psusi@cfl.rr.com> wrote:
> On 01/31/2011 05:12 PM, Lennart Sorensen wrote:
>>
>> Well one of them stores the raid info at the end of the device, so that
>> one offers no help for the bootloader at all. =C2=A0I think the other st=
ores
>
> What do you mean help?
>


I guess that the point of this thread is to determine under what
conditions and where Grub can be installed on a raid array.

Since Grub is somewhat bloated compared to other bootloaders it has
its specific problems. However, the point is that even bootloaders
that do fit into a single sector do need to know where that sector can
be placed, if anywhere, and it is currently not possible to know with
mdraid unless the bootloader reimplements the full mdadm logic itself.

To avoid that mdadm should at the very least provide the information
whether the raid is bios-bootable or not. Ideally it should also
provide a list of sectors unused by the raid format in question.
Failing that at least a document clearly summarizing this for various
raid format versions and mdadm reporting the version would be helpful.

Thanks

Michal

