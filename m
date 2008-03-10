Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JYZ0s-0004ld-8n
	for mharc-grub-devel@gnu.org; Sun, 09 Mar 2008 23:49:22 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JYZ0q-0004ko-GE
	for grub-devel@gnu.org; Sun, 09 Mar 2008 23:49:20 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JYZ0p-0004ju-TS
	for grub-devel@gnu.org; Sun, 09 Mar 2008 23:49:20 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JYZ0p-0004jr-Oj
	for grub-devel@gnu.org; Sun, 09 Mar 2008 23:49:19 -0400
Received: from wf-out-1314.google.com ([209.85.200.172])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <jellegeerts@gmail.com>) id 1JYZ0p-00034p-Li
	for grub-devel@gnu.org; Sun, 09 Mar 2008 23:49:19 -0400
Received: by wf-out-1314.google.com with SMTP id 29so1641606wff.24
	for <grub-devel@gnu.org>; Sun, 09 Mar 2008 20:49:17 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:mime-version:content-type:content-transfer-encoding:content-disposition;
	bh=nORiG0vJ6AEIUtxWrY9crMTtMYgDKUk9MCln87Jf/C4=;
	b=WuOpWWOD30holZ5XhFTCBwMkfCQCTSzna8aUOj16hvkDI+Rd2oo6r4mKCferreatw+p1T11wk0RocV8vTGFZ1WNt4Qi5kQQJI2dw4mn1VHfWoNEGD/ZerLGtmExdXlUCgu5bjpQhjNWSMTXx3fljQAEBbDmH1ZyZovSdnbEBMGM=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:mime-version:content-type:content-transfer-encoding:content-disposition;
	b=hcJwnXd54sEG9UEoVfQuhG57wwpcn/vAMQl8Ht5PpRRDLSNSxnSlNki/PcwPMr/6c9nUE4oO3Hflk9FOXOLwORFtYRGd7koDrJFTo1Obmf6TcZTyyz39Y22onjRUK4B7EI2oqhA8/Mzi2XoWlIE5B1Du64rBwSZMXd0biDLzM70=
Received: by 10.143.36.15 with SMTP id o15mr1457135wfj.182.1205120957830;
	Sun, 09 Mar 2008 20:49:17 -0700 (PDT)
Received: by 10.142.174.17 with HTTP; Sun, 9 Mar 2008 20:49:17 -0700 (PDT)
Message-ID: <bf2cff050803092049l1c34c2c3s3a7b9d4d220b91a2@mail.gmail.com>
Date: Mon, 10 Mar 2008 04:49:17 +0100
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
X-List-Received-Date: Mon, 10 Mar 2008 03:49:20 -0000

It's a laptop from Acer. It's the Acer 5633WLMi (the one with a
120GB harddrive):
	CPU: Intel Core2 Duo 1666MHz
	Motherboard: not sure about this one

I used GRUB-1.96 on ArchLinux before with my own patch to fix a
lag in booting up and it worked. I have tried GRUB with and
without the patch, neither did work (on Gentoo). While 2 weeks
ago on ArchLinux it did.

Output of `ls` in the GRUB rescue prompt doesn't display anything
at all but a newline.

Please CC me in responses.


