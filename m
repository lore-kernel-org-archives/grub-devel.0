Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JjUJo-0006Op-Kl
	for mharc-grub-devel@gnu.org; Wed, 09 Apr 2008 03:02:04 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JjUJm-0006O8-Pu
	for grub-devel@gnu.org; Wed, 09 Apr 2008 03:02:02 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JjUJl-0006Ng-Vm
	for grub-devel@gnu.org; Wed, 09 Apr 2008 03:02:02 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JjUJl-0006Nb-Pf
	for grub-devel@gnu.org; Wed, 09 Apr 2008 03:02:01 -0400
Received: from yw-out-1718.google.com ([74.125.46.155])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <markryde@gmail.com>) id 1JjUJl-0000B4-24
	for grub-devel@gnu.org; Wed, 09 Apr 2008 03:02:01 -0400
Received: by yw-out-1718.google.com with SMTP id 9so493933ywk.66
	for <grub-devel@gnu.org>; Wed, 09 Apr 2008 00:01:58 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:mime-version:content-type:content-transfer-encoding:content-disposition;
	bh=1AfHXtyoq2kDEcvuk4ChQdCTtSNRVAzXvCYJIPoJcaM=;
	b=ItCWfnNhYoY215U5yRjC+js4Y5cXydX2LMpFnn2FBs4vkZ0wLgjeO0TvtnRvk03dtgUBnlCXcqFttPyvACF3QrS+uwK1gIcTMGszdXJ+9/l0EKhTn2lJl/659pMt4w+veE145Pz4/BXTni5aunKaF97SReEqG1XFLJGOZP8uzb8=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:mime-version:content-type:content-transfer-encoding:content-disposition;
	b=CgxgKGnXD0nIg1wSghipDXv/qkTM/bVB3e0BfWkXKAUFHZlfJ23iwco9JvHtRg/QBnpp+YD6f53Whokn5NTjqNfxywz/kVL7j2IiCE9k+X5x16vF+TQnwY7lGZ3wpUjJhQ0QrtGF8t3Hr7UkTluIxHyoRyQw+WPeC0ruY1io874=
Received: by 10.151.113.5 with SMTP id q5mr4547050ybm.245.1207724518215;
	Wed, 09 Apr 2008 00:01:58 -0700 (PDT)
Received: by 10.151.9.12 with HTTP; Wed, 9 Apr 2008 00:01:58 -0700 (PDT)
Message-ID: <dac45060804090001n3141e04ct6e6fb94c7071888a@mail.gmail.com>
Date: Wed, 9 Apr 2008 10:01:58 +0300
From: "Mark Ryden" <markryde@gmail.com>
To: grub-devel@gnu.org
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Booting into a different entry without changing grub.conf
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
X-List-Received-Date: Wed, 09 Apr 2008 07:02:03 -0000

Hello,

I have in my grub.conf this entry: default=0.
This entry has the original kernel and initrd which came with my Linux
distribution.
Instead of booting to the first entry (default=0) , I want to reboot into the
second entry (which will point to a linux kernel I had build myself
for tests).
; but **withouth** changing the (default=0) entry
in grub.conf to the second grub entry (which contains paths to images which
are selected for boot when default=1); this because in
case I will have a panic when booting (which sometimes occur, for
various reasons)
, I want to be able to reboot the machine immedaitely back to default=0.
(In order that I will NOT have the panic again)
Is it possible ?

Regards,
Mark Ryden


