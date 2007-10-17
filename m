Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Ihyfg-0002Nx-S1
	for mharc-grub-devel@gnu.org; Tue, 16 Oct 2007 22:30:08 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Ihyff-0002Mn-Eb
	for grub-devel@gnu.org; Tue, 16 Oct 2007 22:30:07 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Ihyfe-0002Lc-MA
	for grub-devel@gnu.org; Tue, 16 Oct 2007 22:30:07 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Ihyfe-0002LT-Ja
	for grub-devel@gnu.org; Tue, 16 Oct 2007 22:30:06 -0400
Received: from nz-out-0506.google.com ([64.233.162.225])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <john.j35@gmail.com>) id 1Ihyfd-0003Rv-Vz
	for grub-devel@gnu.org; Tue, 16 Oct 2007 22:30:06 -0400
Received: by nz-out-0506.google.com with SMTP id f1so1371365nzc
	for <grub-devel@gnu.org>; Tue, 16 Oct 2007 19:30:05 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=beta;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:mime-version:content-type:content-transfer-encoding:content-disposition;
	bh=qJfnzv+y7NHI2YqdL8dUt97/alIZ9WEhsfYWw7TbspI=;
	b=G+kPWgyNUQeBEFKt5qk4M+MRzI3ch6dxkhjtulkVsqYlLn/g46K5n+Stl0CMUahhPqWiIgdfZlwCt9/TsCtG06KcybcyZxYyPJcP2J/+LbK1w2BfxOgDy3E6GCFqFK6fONk4D4M9n/x3E6ojKPUk0cy+J/OCN14NBtOvx+TiW84=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=beta;
	h=received:message-id:date:from:to:subject:mime-version:content-type:content-transfer-encoding:content-disposition;
	b=twDR4dUW083aaNT59yVh5ZMj+TCE6NK8YloPeHFg7VRqacY6U08GgffvTevuHy7pI3ElOxMH0SQiImeqVK6sqICOBBEnkH6rONDWhFYJbelECdcEBEG0JBMaSeGThd7Qpfe4tn61mP5O+O14LFjyhM0YGJTLAg/nLEDyAGp+dW8=
Received: by 10.142.178.13 with SMTP id a13mr2383518wff.1192588203516;
	Tue, 16 Oct 2007 19:30:03 -0700 (PDT)
Received: by 10.143.33.18 with HTTP; Tue, 16 Oct 2007 19:30:03 -0700 (PDT)
Message-ID: <aa73b9a0710161930k770a3cxbb411ea9b715e254@mail.gmail.com>
Date: Tue, 16 Oct 2007 21:30:03 -0500
From: "John Pierce" <john.j35@gmail.com>
To: grub-devel@gnu.org
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: GRUB on two mbrs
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
X-List-Received-Date: Wed, 17 Oct 2007 02:30:07 -0000

Hello list member, I have hashed this out with a handful of people on
the fedora list and have had no luck making it work in any
permutation.

I have Fedora 7 installed on sda, it has a /dev/sda1 for /boot and
grub was installed to the mbr.  It boots Fedora fine.

I have Mandriva 2008 installed on sdb, it has a /dev/sdb1 for /boot
and grub was installed on the sdb mbr.

I would like to make an stanza in the fedora menu.lst file that will
pass control to the grub installed on sdb's mbr.

I want to do this so that when mandriva updates the kernel I will not
have to modify the menu.lst in the fedora installation.

Note:  I can boot mandriva from the stanza that I created in the
Fedora 7 menu.lst file, but if mandriva updates the kernel then I have
to modify the stanza.

I have tried almost every permutation of the following:

title Mandriva 2008
  rootnoverify (hd1,0)
  makeactive
  chainloader +1

I have tried it with chainloader, chainloader (hd1,0), chainloader
(hd1,0)+1.  I have tried with root (hd1,0).

I thought I had read somewhere one time that this could be done, but I
cannot find it any where.

Any thoughts or advice would be appreciated.

-- 
John
Registered Linux User 263680, get counted at
http://counter.li.org


