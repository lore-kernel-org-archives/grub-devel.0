Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1PhNkL-00049r-VN
	for mharc-grub-devel@gnu.org; Mon, 24 Jan 2011 09:50:22 -0500
Received: from [140.186.70.92] (port=38943 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1PhNkI-00048P-Uk
	for grub-devel@gnu.org; Mon, 24 Jan 2011 09:50:19 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <l.gnanasekar@gmail.com>) id 1PhNkG-00060X-K0
	for grub-devel@gnu.org; Mon, 24 Jan 2011 09:50:17 -0500
Received: from mail-iw0-f169.google.com ([209.85.214.169]:46286)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <l.gnanasekar@gmail.com>) id 1PhNkG-000605-EM
	for grub-devel@gnu.org; Mon, 24 Jan 2011 09:50:16 -0500
Received: by iwn40 with SMTP id 40so4990280iwn.0
	for <grub-devel@gnu.org>; Mon, 24 Jan 2011 06:50:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:from:date:message-id:subject:to
	:content-type; bh=Vz1oP3LcLk2h2OvtLAG4TEoKKe7v9287wzdy1SvAEkg=;
	b=l1/rB9NgbrqvNsdXSG5b7IjqW3g9SzaNLa2c29ZYPB+SIucN32xuobE+Hq3DcRCQKC
	Bop2AisIxwoswDsYkeYc73uZ364xs9y59Ahljoa9CcXzg66FmWVUy1VW8EQJn0aAuzeL
	iB785IUd4HYIgK/tSAB7ngyix+SnjXW9BLHqM=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:from:date:message-id:subject:to:content-type;
	b=EBtm5Vh4JATHy3j4z77JyeDh5STsIT3VN0VMH66YrjYHmIKI8wZzPYyt9VgbfKBIOw
	aGk5WuVRxy/oICMWWBdJ6+Pc0lgynnoK2d9Gm9pSVuK5qeUPnHSBbV2AdIFkrhF025m1
	kqNg5w179CuilJQObcTfNdmrVjkF2iVFUkmXQ=
Received: by 10.42.178.129 with SMTP id bm1mr4915620icb.121.1295880614897;
	Mon, 24 Jan 2011 06:50:14 -0800 (PST)
MIME-Version: 1.0
Received: by 10.42.180.135 with HTTP; Mon, 24 Jan 2011 06:49:54 -0800 (PST)
From: Gnanasekar Loganathan <l.gnanasekar@gmail.com>
Date: Mon, 24 Jan 2011 20:19:54 +0530
Message-ID: <AANLkTinL5ytCsD-a112pXuXSq6DS3O5zFn9Lof2j+jaW@mail.gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Regarding writing into raw file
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
X-List-Received-Date: Mon, 24 Jan 2011 14:50:20 -0000

Hi All,

I try to opening a file called "(hd0,2,a)+10" from GRUB.
For me open got success and able read some of the data.
But i'm not able to write some data into the file, getting "out of
partition" error.

Kindly help me, how to open, read and write into a raw file from the GRUB.

FYI: Partition type is NetBSD one.

If you need any info, kindly revert back.

Thanks,
Gnana

