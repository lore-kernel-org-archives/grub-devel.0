Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JJp78-0004H8-RL
	for mharc-grub-devel@gnu.org; Tue, 29 Jan 2008 06:58:54 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JJp76-0004FQ-S6
	for grub-devel@gnu.org; Tue, 29 Jan 2008 06:58:53 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JJp75-0004Ea-Cb
	for grub-devel@gnu.org; Tue, 29 Jan 2008 06:58:52 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JJp75-0004EX-95
	for grub-devel@gnu.org; Tue, 29 Jan 2008 06:58:51 -0500
Received: from hs-out-0708.google.com ([64.233.178.243]
	helo=hs-out-2122.google.com)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <shirishag75@gmail.com>) id 1JJp74-00073o-WA
	for grub-devel@gnu.org; Tue, 29 Jan 2008 06:58:51 -0500
Received: by hs-out-2122.google.com with SMTP id 55so2053573hsc.10
	for <grub-devel@gnu.org>; Tue, 29 Jan 2008 03:58:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:mime-version:content-type:content-transfer-encoding:content-disposition;
	bh=QvO9MAIJpVounhg1LfjLgYNXdZgOEO35XjEYz2rzzo8=;
	b=xHr96aij/lFLox0u4I9l6mCMJiAIMDS63QC/Ev4soVUVh4K4Y+ma9TcY0a9hFfoOXLbslaVJQ7qiYFUN4HqVNsnnKYXZ5qmrXvCSlMa9uHog/nozvu3olcjxJD/0x/rGtlp1daOBt8OrwW+Z+XV+Xik9HZJL6QVa+I+OA0QFjG4=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:mime-version:content-type:content-transfer-encoding:content-disposition;
	b=TwleaRoT7469UD92l8CLGxZupBUiiLDY6FJ2MdXWY12GDPGUWaw7C8mmp0EBtLP1JiM6pUsMv3zQxzkrfX33CqBme7SJidAUBFnJAVyFGv3vPViTTkQj9UPs4y+fPNoSArqsbKds7G7JwkE2xfVfRyTzDoxtR/F/4ujGS6jWZ/M=
Received: by 10.142.72.21 with SMTP id u21mr573222wfa.65.1201607925340;
	Tue, 29 Jan 2008 03:58:45 -0800 (PST)
Received: by 10.142.212.4 with HTTP; Tue, 29 Jan 2008 03:58:45 -0800 (PST)
Message-ID: <511f47f50801290358o5e94d94cpd548ecf737447ef9@mail.gmail.com>
Date: Tue, 29 Jan 2008 17:28:45 +0530
From: shirish <shirishag75@gmail.com>
To: grub-devel@gnu.org
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
X-detected-kernel: by monty-python.gnu.org: Linux 2.4-2.6 (Google crawlbot)
Subject: Menu.lst doesn't get updated with grub 1.95+20071101-1 release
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
X-List-Received-Date: Tue, 29 Jan 2008 11:58:53 -0000

Hi all,
This might be no longer the matter at head but since I've the issue
hence posting the same. Might be a repost in which I'm sorry.

 I'm running grub 1.95+20071101-1 release on Hardy.

This is the pastebin of menu.lst http://pastebin.ca/877007

while this is the pastebin of grub.cfg http://pastebin.ca/877010

when I do sudo update-grub I get this :-

shirish@Mugglewille:~$ sudo update-grub
[sudo] password for shirish:
Updating /boot/grub/grub.cfg ...
Found linux image: /boot/vmlinuz-2.6.24-5-generic
Found initrd image: /boot/initrd.img-2.6.24-5-generic
Found linux image: /boot/vmlinuz-2.6.24-4-generic
Found initrd image: /boot/initrd.img-2.6.24-4-generic
Found linux image: /boot/vmlinuz-2.6.24-2-generic
Found initrd image: /boot/initrd.img-2.6.24-2-generic
Found memtest86+ image: /boot/memtest86+.bin
done

Now this doesn't effect menu.lst & unfortunately grub2 doesn't work
(the menu doesn't work something to do with unifont.pff). So each time
I've to manually add entries to /boot/grub/menu.lst to tell where the
new kernels are.

Any ideas, suggestions other than installing grub 0.97 ?

-- 
          Regards,
          Shirish Agarwal
  This email is licensed under http://creativecommons.org/licenses/by-nc/3.0/

065C 6D79 A68C E7EA 52B3  8D70 950D 53FB 729A 8B17


