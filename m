Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Lqfoa-0007K1-OQ
	for mharc-grub-devel@gnu.org; Sun, 05 Apr 2009 23:48:04 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LqfoY-0007HX-Hx
	for grub-devel@gnu.org; Sun, 05 Apr 2009 23:48:02 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LqfoX-0007HL-4Y
	for grub-devel@gnu.org; Sun, 05 Apr 2009 23:48:01 -0400
Received: from [199.232.76.173] (port=54292 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LqfoW-0007HI-Vm
	for grub-devel@gnu.org; Sun, 05 Apr 2009 23:48:01 -0400
Received: from qw-out-1920.google.com ([74.125.92.149]:8449)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <dallas.a.clement@gmail.com>) id 1LqfoW-0004Z3-Iz
	for grub-devel@gnu.org; Sun, 05 Apr 2009 23:48:00 -0400
Received: by qw-out-1920.google.com with SMTP id 5so1407086qwf.24
	for <grub-devel@gnu.org>; Sun, 05 Apr 2009 20:47:59 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:date:message-id:subject
	:from:to:content-type:content-transfer-encoding;
	bh=akpSMdTirQ5hpM1dgexCQK9x2Lg/m4HKhDEHrctgt5k=;
	b=PMA0+Y83+FIxq72yDWtTABqNbtn7D5VOS9y+5LTfaOaOm7R3PDcLLem7X9rsSCtqxm
	crLkVa50n++lF7x8FWAZjzXBvdWJKZmuE7W8i9fEOEeijqKb5YLJsh9lYjZRfc5nbuy+
	0oD9C7vRS7VrCN2exqGVReN7KKw6bGVaXJUsw=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	b=XQe9matqg6lERdYNf9dykGWV2F/SP1Lt6d97BS9f5M7Oy8R+WIggpmxO5RYFmvwDd8
	JaScO1A7bMdMwBEPKSdps2FyjMXwnkoYmj9jOIg7HGdxG/2qNNrkb5DSNyK9TQYVRxzv
	v4wmZdNGDKfbqvza8hmJkYr6DFWGoPU1glZUc=
MIME-Version: 1.0
Received: by 10.220.76.1 with SMTP id a1mr3186331vck.101.1238989679330; Sun, 
	05 Apr 2009 20:47:59 -0700 (PDT)
Date: Sun, 5 Apr 2009 22:47:59 -0500
Message-ID: <801b48df0904052047w45f3de40u752f002c92b09e20@mail.gmail.com>
From: Dallas Clement <dallas.a.clement@gmail.com>
To: grub-devel@gnu.org
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: grub2 and network boot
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
X-List-Received-Date: Mon, 06 Apr 2009 03:48:03 -0000

Hello All,

Forgive me for asking a newb question, but could someone please tell
me how to configure grub2 to do either a TFTP or NFS boot?  I am
assuming this functionality exists in grub2.

I'm working with a 686 processor and a Realtek 8169 PHY.

Any pointers would be greatly appreciated.

Thanks,

Dallas Clement


