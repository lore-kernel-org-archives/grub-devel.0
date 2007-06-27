Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1I3dmy-0007vV-3F
	for mharc-grub-devel@gnu.org; Wed, 27 Jun 2007 16:06:56 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1I3dmw-0007v1-Iu
	for grub-devel@gnu.org; Wed, 27 Jun 2007 16:06:54 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1I3dmw-0007ui-57
	for grub-devel@gnu.org; Wed, 27 Jun 2007 16:06:54 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1I3dmv-0007uf-Qt
	for grub-devel@gnu.org; Wed, 27 Jun 2007 16:06:54 -0400
Received: from ik-out-1112.google.com ([66.249.90.182])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <shirishag75@gmail.com>) id 1I3dmv-0001oR-An
	for grub-devel@gnu.org; Wed, 27 Jun 2007 16:06:53 -0400
Received: by ik-out-1112.google.com with SMTP id c29so377611ika
	for <grub-devel@gnu.org>; Wed, 27 Jun 2007 13:06:51 -0700 (PDT)
DKIM-Signature: a=rsa-sha1; c=relaxed/relaxed; d=gmail.com; s=beta;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:mime-version:content-type:content-transfer-encoding:content-disposition;
	b=sfsvPZSIG9mjE13AjMDGrt3m363w34ASPFl1reFOaSaYE86NUTGXIKN8dwfnCZ7J4WQouQMJJH/piUT/AHhaAb9Ky5mJLf1oIHU5TdLq9JSuh3MRMKAwSZ4i2uS0X4kSdZPgnv5g3ofTTc9Oo8FQLLIPsYszuGkBJrkfP3955Wg=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=beta;
	h=received:message-id:date:from:to:subject:mime-version:content-type:content-transfer-encoding:content-disposition;
	b=BF79QKgUbO27VBfEjlDTej5VkjRrgI0D9UPt27cyGhVw5+2hy1fPvLTyeYZurnWcJUCVSQmfDIC5QSRcgH9b/EfnwEfN7r1kl4qhebA9RMe7iUCmx1KUEua3D/NHLROGBmLJ6aMxZ0Dja5UuWuFFPxMxP9U9Fu/wmQgUU2dCjiw=
Received: by 10.78.201.15 with SMTP id y15mr509219huf.1182974811466;
	Wed, 27 Jun 2007 13:06:51 -0700 (PDT)
Received: by 10.78.90.10 with HTTP; Wed, 27 Jun 2007 13:06:51 -0700 (PDT)
Message-ID: <511f47f50706271306v73508bcbg417b614524885244@mail.gmail.com>
Date: Thu, 28 Jun 2007 01:36:51 +0530
From: shirish <shirishag75@gmail.com>
To: grub-devel@gnu.org
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
X-detected-kernel: Linux 2.6 (newer, 2)
Subject: Re: GRUB 2 does not show new kernel :(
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
X-List-Received-Date: Wed, 27 Jun 2007 20:06:54 -0000

Hi Ben,
      First some observations. I have been trying to see your mail at
http://lists.gnu.org/archive/html/grub-devel/ as it takes some time
before it comes in the digest mode. I came to understand that I have
been approaching/barking up the wrong tree. But I'm getting ahead of
myself.

First of all, thanks to you, I saw again and indeed grub.cfg was
write-protected .

-rw-r--r-- 1 root root   2256 2007-06-09 14:19 acorn.mod
-rw-r--r-- 1 root root   4840 2007-06-09 14:19 affs.mod
-rw-r--r-- 1 root root   2600 2007-06-09 14:19 amiga.mod
-rw-r--r-- 1 root root   2704 2007-06-09 14:19 apple.mod
-rw-r--r-- 1 root root   2600 2007-06-09 14:19 bitmap.mod
-rw-r--r-- 1 root root   2132 2007-06-09 14:19 blocklist.mod
-rw-r--r-- 1 root root    512 2007-06-09 14:19 boot.img

a small sample tells that its the only one, the rest have write access by root.
 A quick chmod 644 was all it required to change to the editable mode.
Hence  edited it.

What I was mistaking all along was the grub one to the grub 2 which is
the topmost link (Chainload to Grub 2) which now shows me the error
that I need to load the kernel first.

Another thing what that removal of code actually did was show me the
menu, before this the Grub 2 menu used to be empty (nothing there) so
used to think its some kind of placeholder or something. Now I know
its a work in progress.

Sorry for leading you up the wrong path. I will need to boot up couple
of times before I can fully say what the errors are so you could guide
me what to do next.
-- 
          Shirish Agarwal
  This email is licensed under http://creativecommons.org/licenses/by-nc/3.0/

065C 6D79 A68C E7EA 52B3  8D70 950D 53FB 729A 8B17


