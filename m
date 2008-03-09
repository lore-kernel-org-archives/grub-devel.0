Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JYUca-0002zr-2i
	for mharc-grub-devel@gnu.org; Sun, 09 Mar 2008 19:08:00 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JYUcY-0002yB-Gy
	for grub-devel@gnu.org; Sun, 09 Mar 2008 19:07:58 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JYUcX-0002wb-1v
	for grub-devel@gnu.org; Sun, 09 Mar 2008 19:07:58 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JYUcW-0002wY-Uc
	for grub-devel@gnu.org; Sun, 09 Mar 2008 19:07:56 -0400
Received: from wf-out-1314.google.com ([209.85.200.172])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <jellegeerts@gmail.com>) id 1JYUcW-0004iJ-UB
	for grub-devel@gnu.org; Sun, 09 Mar 2008 19:07:57 -0400
Received: by wf-out-1314.google.com with SMTP id 29so1544961wff.24
	for <grub-devel@gnu.org>; Sun, 09 Mar 2008 16:07:54 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:mime-version:content-type:content-transfer-encoding:content-disposition;
	bh=D0DsR+aNehp+NXQva8BItXsxgaHAbwEbYV42QjlWY6g=;
	b=pKMh+NRyT8MjwvTBko/VSBZdu0IoN78ub+9xx6ONQAwayjMTdwr1Z8BuF6aVuMUXUtBamJYUMZGsztAldVecqDTB5oBxXUUMWkBTEIgesAPTHOLPZm8CjQk8BDSZ8t8q82LB1Mnv+pr+G4S+DGbg5Resc71Fe9vFvqZ5NHSrd0Y=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:mime-version:content-type:content-transfer-encoding:content-disposition;
	b=CT48l1/ANbDJUgbLmriy7t4tFhB8BdK/Nr6GAHPCTE6CJGcXIyL5WTlMBRiDvmzA7respqeBegwld/OqvFrQtszGKbQFlYDz9HCB3VJmJ4krpmzZ1il9eD/kswcvd05yAe9GCDqtllzRmVwTV9o2CtDvo/zYeuUQ6WbOBjAFB4Y=
Received: by 10.142.222.21 with SMTP id u21mr1419008wfg.231.1205104074823;
	Sun, 09 Mar 2008 16:07:54 -0700 (PDT)
Received: by 10.142.174.17 with HTTP; Sun, 9 Mar 2008 16:07:54 -0700 (PDT)
Message-ID: <bf2cff050803091607p6a50d05aiad48f77280e3f15a@mail.gmail.com>
Date: Mon, 10 Mar 2008 00:07:54 +0100
From: "Jelle Geerts" <jellegeerts@gmail.com>
To: grub-devel@gnu.org
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: GRUB-1.96 won't boot, boots into rescue prompt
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
X-List-Received-Date: Sun, 09 Mar 2008 23:07:58 -0000

Hello,

After installing Gentoo + GRUB 1.96 and rebooting; I get a
"grub rescue>" prompt. I've ran `grub-install /dev/sda' and
`update-grub'.

I had to modify `/etc/grub.d/10_linux' in order to let it find
`/boot/kernel-2.6.23-gentoo-r9'. I don't think that this should
matter since `update-grub' displayed a message that Linux was
found (and the exact kernel filename matched the one I wanted).

Now some debugging information. In the "grub rescue>" prompt,
`insmod normal' resulted in `error: unknown device'.

`set' returned:
prefix=(hd0,2)/boot/grub
root=hd0,2

In Linux, my /dev/sda1 is swap and /dev/sda2 is the Linux ext3
partition.

Please CC me in responses.

Thanks in advance,
Jelle Geerts


