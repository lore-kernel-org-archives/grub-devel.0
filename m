Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KMvUp-0001EC-I6
	for mharc-grub-devel@gnu.org; Sat, 26 Jul 2008 21:56:27 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KMvUo-0001Ch-1v
	for grub-devel@gnu.org; Sat, 26 Jul 2008 21:56:26 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KMvUl-0001Ao-8r
	for grub-devel@gnu.org; Sat, 26 Jul 2008 21:56:25 -0400
Received: from [199.232.76.173] (port=48587 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KMvUl-0001Ak-57
	for grub-devel@gnu.org; Sat, 26 Jul 2008 21:56:23 -0400
Received: from wf-out-1314.google.com ([209.85.200.173]:16089)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <dan.callahan@gmail.com>) id 1KMvUk-0007ns-Li
	for grub-devel@gnu.org; Sat, 26 Jul 2008 21:56:23 -0400
Received: by wf-out-1314.google.com with SMTP id 28so3265756wfc.24
	for <grub-devel@gnu.org>; Sat, 26 Jul 2008 18:56:14 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to
	:subject:mime-version:content-type:content-transfer-encoding
	:content-disposition;
	bh=ld8jo0AC+MKlyYenwUYGnmAHR+nyrucmr8YzAObKsbE=;
	b=K07X9gww6cpvQxUXJAXupZoyxdMWay1+02vOSIQ6IMnfe/Rb+YUUP3G39S5Xb//Djm
	Oasn6ByeIOaNnNjZIJdCGb7C4mQg2U+nuS3NvX7wcj83n5EexagyRbuId3gBh5xHoinl
	C6mhzCVpbFQJ0Ky8Fm0MYRDJzYa9WRBA6Vg+c=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:mime-version:content-type
	:content-transfer-encoding:content-disposition;
	b=UXt06ntrQdjsM1fyRq1/c06LSQ4rTgQe75iaS6zaNLlAReWZGd8S5WnltPwaVTYrgU
	wv1S/dYKLWyb9SQvQwqQJmESKUsWY8jak/cwlQNFUsnQg6ETsjy1jaSyIEIcI2wDR8o2
	8yjYYC1g9wUIffM7GpYn9+w71oGEG+kFOhw2Y=
Received: by 10.142.148.10 with SMTP id v10mr1082422wfd.303.1217123774103;
	Sat, 26 Jul 2008 18:56:14 -0700 (PDT)
Received: by 10.143.49.7 with HTTP; Sat, 26 Jul 2008 18:56:14 -0700 (PDT)
Message-ID: <8d4ac6e00807261856p516c884eldb3ca1c1cda3b37b@mail.gmail.com>
Date: Sat, 26 Jul 2008 20:56:14 -0500
From: "Dan Callahan" <dan.callahan@gmail.com>
To: grub-devel@gnu.org
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: "Out of Partition" error on XFS still occuring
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
X-List-Received-Date: Sun, 27 Jul 2008 01:56:26 -0000

Hi, I seem to be able to recreate the xfs "out of partition" error
using Debian's most recent grub-pc release, 1.96+20080724-2.

This bug is being tracked at
http://bugs.debian.org/cgi-bin/bugreport.cgi?bug=3D436943 , and was
first reported one year ago. A patch from Niels B=F6hm last month was
thought to resolve it, but I'm still seeing the issue.

A dd copy of the offending filesystem is available at
http://neoflux.net/tmp/xfs-boot.tar.gz (8.9 MB compressed, 243 MB
uncompressed, link should remain active through August.)

Mounted as a loopback device in grub-emu, ls (device) detects that it
is xfs, but ls (device)/ and ls (device)/grub fail with the out of
partition error.

Thanks,
-Dan


