Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NyEMY-0002gV-Se
	for mharc-grub-devel@gnu.org; Sat, 03 Apr 2010 21:10:54 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NyEMW-0002cG-Tf
	for grub-devel@gnu.org; Sat, 03 Apr 2010 21:10:52 -0400
Received: from [140.186.70.92] (port=34148 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NyEMV-0002Zs-TI
	for Grub-devel@gnu.org; Sat, 03 Apr 2010 21:10:52 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <famcool@gmail.com>) id 1NyEMU-0007wS-UI
	for Grub-devel@gnu.org; Sat, 03 Apr 2010 21:10:51 -0400
Received: from mail-pz0-f198.google.com ([209.85.222.198]:61461)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <famcool@gmail.com>) id 1NyEMU-0007wK-PL
	for Grub-devel@gnu.org; Sat, 03 Apr 2010 21:10:50 -0400
Received: by pzk36 with SMTP id 36so2568206pzk.24
	for <Grub-devel@gnu.org>; Sat, 03 Apr 2010 18:10:49 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:from:date:received
	:message-id:subject:to:content-type;
	bh=V6QjqA5HVKIzTnc0/Vv6b8HGsOcmx3YD0rtsNzJVRdI=;
	b=Y9djlqKpz0qDPOk51+vH9ZfS6Z1Hnirj2QTy+QKpyvtWL7/EWGEcggA4XkFPnV6/aU
	v7YEo+vKdkREyl4etGNfZqYpMfkCYVULOX23f0N6MLi5gbdGhL9I21Rv/1wJaNi64BzI
	hOmC4W1woiuBXP+goREiGhME7gQ+sj7zedkZo=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:from:date:message-id:subject:to:content-type;
	b=v3CbZlsHJXnNXzDTQv5+R9ljb+zoZZL1QVyTiQk5fiGmtxZ5032+WuREWQMwIZhMam
	66dyGK0C8AFA3gerxqjIAttomCSerLG58nA0eqzc30Y8PclnxOmrZV5UfjMBZIJYqQjA
	TMwOu4Bd7EVNpW73TOrYgnbOwzVnNHIqd/JPY=
MIME-Version: 1.0
Received: by 10.142.221.14 with HTTP; Sat, 3 Apr 2010 18:10:29 -0700 (PDT)
From: Fam Zheng <famcool@gmail.com>
Date: Sun, 4 Apr 2010 09:10:29 +0800
Received: by 10.142.201.20 with SMTP id y20mr1349442wff.63.1270343449057; Sat, 
	03 Apr 2010 18:10:49 -0700 (PDT)
Message-ID: <m2v81ad598c1004031810w135dc6e1ya6c3694a06779a43@mail.gmail.com>
To: The development of GNU GRUB <Grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Cc: 
Subject: Supporting for MINIX v3 filesystem
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sun, 04 Apr 2010 01:10:53 -0000

Hi!

I assume by now only MINIX v1 and v2 filesystems are supported by
GRUB2, is it possible for MFS v3 to be accessed, which is the only
used filesystem for the latest MINIX releases. We have a project to
make MINIX Multiboot compliant, so if it is the case, I'd like to try
to add that support to GRUB.

Please share your suggestions.

-- 
Best Regards!
Fam


