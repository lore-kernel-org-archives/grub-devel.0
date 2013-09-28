Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VPt8E-0006L2-KA
	for mharc-grub-devel@gnu.org; Sat, 28 Sep 2013 07:56:18 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:38820)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <rsb@berentweb.com>) id 1VPt86-0006KJ-Ak
	for grub-devel@gnu.org; Sat, 28 Sep 2013 07:56:16 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <rsb@berentweb.com>) id 1VPt7z-0002Yz-PG
	for grub-devel@gnu.org; Sat, 28 Sep 2013 07:56:10 -0400
Received: from mail-qc0-x230.google.com ([2607:f8b0:400d:c01::230]:56711)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <rsb@berentweb.com>) id 1VPt7z-0002Yr-06
	for grub-devel@gnu.org; Sat, 28 Sep 2013 07:56:03 -0400
Received: by mail-qc0-f176.google.com with SMTP id t7so2404244qcv.21
	for <grub-devel@gnu.org>; Sat, 28 Sep 2013 04:56:01 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=berentweb.com; s=google;
	h=mime-version:reply-to:sender:date:message-id:subject:from:to
	:content-type; bh=TWjNfjAD4FBzQRuZhns+wy8pdNNRHulZX1HDr9SQmhg=;
	b=D7hUXD50CYXrcnbJgYSENqlpobEG7H6FtL5EuufvPNhJbZipbYnk97k0NXp7PJp66c
	ndJK1NT5Bp2shkftLUgD548JlLayLl/DZaQSbMWrat12UkD3LcGLfyjEJEf/4vPgw7yl
	KqOJbjZR+OpayErZOgKmj9LuDSssWEnwwiEvw=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:reply-to:sender:date:message-id
	:subject:from:to:content-type;
	bh=TWjNfjAD4FBzQRuZhns+wy8pdNNRHulZX1HDr9SQmhg=;
	b=blkDtQYDhvaoxShMuTzd4OF/5EgzucIc8VFuQPTBU+RQDSTGR8XmcAIbkCH3KvbGvM
	5HvDCrqpyDuGByuZEz13pVh8oXihwnhk5PVG4a3z+nqKwyjbgOqjCjzqGnqgUzgbs81z
	0M5xbx33SU/pmnzqamGUcsRbs3NbXBq6dpJUtYZGDUx4cAuSWE/DBsr/kWngOXDmHMao
	f1yMitMCGK3jom2vmu6wZ6ysv1kaCSJPEqnQzgz6S/j0bZKx4PBc5VWivt1+uw9NdXI0
	KwBATHFq5m/qOn6WvYIVJtg5jeOcHLgbrHFe/NAANtlskT+1ge2RHvfTmrV4jMLiIFoU
	goSQ==
X-Gm-Message-State: ALoCoQkpxbMPk1nWg+rikmm//G4u77eNbjkAMzYQg8yZfEEQYVG1b3qBnpABwQjjS4vTyE0zOJeq
MIME-Version: 1.0
X-Received: by 10.49.88.3 with SMTP id bc3mr15547681qeb.30.1380369361439; Sat,
	28 Sep 2013 04:56:01 -0700 (PDT)
Sender: rsb@berentweb.com
Received: by 10.224.40.198 with HTTP; Sat, 28 Sep 2013 04:56:01 -0700 (PDT)
X-Originating-IP: [94.123.124.3]
Date: Sat, 28 Sep 2013 14:56:01 +0300
X-Google-Sender-Auth: 3yHM6gskpubcmIs6ZtayAlUuF7k
Message-ID: <CAPSTsks+wtHLua6RsktGx1RHAwGQY0bGsSGYrP1Ao0uTciFzAQ@mail.gmail.com>
Subject: grub2 boot root-on-zfs errors
From: Beeblebrox <zaphod@berentweb.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:400d:c01::230
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sat, 28 Sep 2013 11:56:17 -0000

>> I dare to guess - install zfs library.

My system is FreeBSD - separate zfs library is a linuxism, since in
FreeBSD zfs is part of base source (/usr/src) and vannot be installed
as a separate package unlike in linux.

If you mean here that grub has separate zfslib source code, I have not found it.

>> it is used only to build user level utilites
What are those utilities, like zfsinfo in grub command-line?

