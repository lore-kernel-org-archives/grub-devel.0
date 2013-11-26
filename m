Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VlFSY-0004Nn-6s
	for mharc-grub-devel@gnu.org; Tue, 26 Nov 2013 05:01:34 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:55760)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <rsb@berentweb.com>) id 1VlFSQ-0004EL-0o
	for grub-devel@gnu.org; Tue, 26 Nov 2013 05:01:32 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <rsb@berentweb.com>) id 1VlFSJ-0003yA-9P
	for grub-devel@gnu.org; Tue, 26 Nov 2013 05:01:25 -0500
Received: from mail-qa0-x22c.google.com ([2607:f8b0:400d:c00::22c]:57559)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <rsb@berentweb.com>) id 1VlFSJ-0003y5-3F
	for grub-devel@gnu.org; Tue, 26 Nov 2013 05:01:19 -0500
Received: by mail-qa0-f44.google.com with SMTP id i13so4175090qae.17
	for <grub-devel@gnu.org>; Tue, 26 Nov 2013 02:01:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=berentweb.com; s=google;
	h=mime-version:reply-to:sender:date:message-id:subject:from:to
	:content-type; bh=oGoRoyiz0SI7WxJq2oo7quaPz9uY9Fer0ikDva/OeB8=;
	b=UgS2TjvG9aqR/mjk7F+dgwbDpRkUNLCtsXqz5jGGMFY5eA9K93VCgWZfAyrRcSq/0R
	Gxf3MWb/ehZs6J+dnZ3gJyi76spEJGcmtr4d0DcNpM2IvOCKpldackiqAtjGWfN9rpF8
	5ZmKzN49U1S3D0O/7aTEy6lG1tkPobskmtbOI=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:reply-to:sender:date:message-id
	:subject:from:to:content-type;
	bh=oGoRoyiz0SI7WxJq2oo7quaPz9uY9Fer0ikDva/OeB8=;
	b=HW60s8zJ5S3gMydXkrgJ7fVGqjkwRsp+/GnGghN1xr2U2NPZSFjGnC2xTWwNlaZ4Sq
	zq/nukA5+H0GCLN31RRfKJE9vrjQvi7+ZeG4MFb314DKTcYYgPWYUQJks5T0wMK5OZbZ
	8wky+/Cp7cOjtbqFK0zkltK22PEZPDmIWVG2lkqC+w/tUFPigCt4tOC+JdoMlgMZTOeK
	eHhHrlr0a8lc2XTOQ9C9OrdqyhKxmrnr/XvpNiiiT628JUJqFTQjk/0hs0MH6yZA1DoV
	VCka6wdWWAVCGuq+xDtwkuGZohlitZMpVx7dIeVUVq76zenb85fqe6oUi/tniyP3hLCW
	Rfmg==
X-Gm-Message-State: ALoCoQmORdRI1298I/qmcHEmXG5TbdW6O0b79fmZ8qdyMtv35haxoZSrPJp7EN8EFCfmi4JyEYcX
MIME-Version: 1.0
X-Received: by 10.49.95.233 with SMTP id dn9mr53831256qeb.54.1385460078483;
	Tue, 26 Nov 2013 02:01:18 -0800 (PST)
Sender: rsb@berentweb.com
Received: by 10.224.122.19 with HTTP; Tue, 26 Nov 2013 02:01:18 -0800 (PST)
X-Originating-IP: [83.66.220.80]
Date: Tue, 26 Nov 2013 12:01:18 +0200
X-Google-Sender-Auth: BuOJZFS_gHohljxGLiddw7d_Q3M
Message-ID: <CAPSTsktsK0QP-j3ZxQfYK4-gv1sunmMjc4=fA1v94cRjfstvig@mail.gmail.com>
Subject: Re: Configure grub for pxe boot and nfs-mounted root
From: Beeblebrox <zaphod@berentweb.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:400d:c00::22c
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
X-List-Received-Date: Tue, 26 Nov 2013 10:01:32 -0000

Since I got grub's pxe set to go, I have started to try the ideas & solutions.
* Answer to my first question from previous post (I don't see a way
where tftp-server would be able to serve-up the grub menu if it were
in say /data/tftp path?): This seems not possible. TFTPD cannot chroot
(-s) unless the folder structure is inside the jail. Setting to
different NFS path gives "folder not found" error from tftpd. (posted
for informational purposes)
* grub-mknetdir creates 700 permission folder structure. It needs to
be changed to 755 in order for tftpd to serve "core.0" (744 is
insufficient).
* grub-mknetdir folder is /data/amd64//boot/grub. I created a grub.cfg
under there AND under i386-pc. The client shows "welcome to grub"
message, then falls to "file not found". Was I supposed to pass the
grub.cfg location when I ran grub-mknetdir?
* Which insmod need for NFS exported folders? There's no nfs*.mod?
* Since I have 3 separate NFS exports which grub will choose from on
the menu, is it possible to create a "device.map" file with something
like:
(hd0,0) 192.168.2.1:/data/amd64
(hd0,1) 192.168.2.1:/data/i386
(hd0,2) 192.168.2.1:/data/isos
That way, I could do and change  set root='hd0,1 or 2 or 3' for each
menu entry? Or is the device.map deprecated?

Thanks for the input

