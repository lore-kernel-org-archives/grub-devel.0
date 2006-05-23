Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1FiL9y-0003aM-Da
	for mharc-grub-devel@gnu.org; Mon, 22 May 2006 20:54:06 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1FiL9x-0003aH-H4
	for grub-devel@gnu.org; Mon, 22 May 2006 20:54:05 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1FiL9v-0003Zx-Qd
	for grub-devel@gnu.org; Mon, 22 May 2006 20:54:04 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1FiL9v-0003Zu-LY
	for grub-devel@gnu.org; Mon, 22 May 2006 20:54:03 -0400
Received: from [64.233.184.224] (helo=wr-out-0506.google.com)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1FiLE1-0003dN-M1
	for grub-devel@gnu.org; Mon, 22 May 2006 20:58:18 -0400
Received: by wr-out-0506.google.com with SMTP id 68so1949255wra
	for <grub-devel@gnu.org>; Mon, 22 May 2006 17:54:02 -0700 (PDT)
DomainKey-Signature: a=rsa-sha1; q=dns; c=nofws; s=beta; d=gmail.com;
	h=received:message-id:date:from:to:subject:mime-version:content-type:content-transfer-encoding:content-disposition;
	b=S5fqew7Aqf0wHEq/Z1c/UIZ0L4B9zB8h6lwt+i70ysNxGNesxVffGN2JxFQTmrU4/1II+/ztfHjf6UcbujaNYpJOkKV564/R2dEb2aUESvus/QoDdznVD+uM7/FU0pcw/e6PbFj2Ji2U2e+EQqaSdKORksl3vvKg5AGSnkFxXdY=
Received: by 10.65.145.14 with SMTP id x14mr1427468qbn;
	Mon, 22 May 2006 17:54:02 -0700 (PDT)
Received: by 10.65.40.12 with HTTP; Mon, 22 May 2006 17:54:02 -0700 (PDT)
Message-ID: <7ecfc990605221754t735b2db4je8e80500a1a8f424@mail.gmail.com>
Date: Tue, 23 May 2006 08:54:02 +0800
From: "lee shaver" <lbgwjl@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline
Subject: the 0.9X version grub.conf not be supported by 1.9X?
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
X-List-Received-Date: Tue, 23 May 2006 00:54:05 -0000

Hi,all.
I have rebuild the lattest version grub in my FC3(with grub-0.95),
after grub-install and reboot, I can't found the OS menu, but the
shell interface comes.
I have to use
linux XXX
initrd XXX
boot
to boot my OS.
the old version grub.conf not be supported? then what is the new
format config file?


