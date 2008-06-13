Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1K7BIG-0003mL-VS
	for mharc-grub-devel@gnu.org; Fri, 13 Jun 2008 11:34:25 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1K7BIE-0003la-LP
	for grub-devel@gnu.org; Fri, 13 Jun 2008 11:34:22 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1K7BIC-0003lC-CG
	for grub-devel@gnu.org; Fri, 13 Jun 2008 11:34:21 -0400
Received: from [199.232.76.173] (port=39360 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1K7BIC-0003l8-71
	for grub-devel@gnu.org; Fri, 13 Jun 2008 11:34:20 -0400
Received: from wa-out-1112.google.com ([209.85.146.183]:36775)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <michael.grunditz@gmail.com>) id 1K7BIC-0000Hx-0q
	for grub-devel@gnu.org; Fri, 13 Jun 2008 11:34:20 -0400
Received: by wa-out-1112.google.com with SMTP id m34so3308983wag.10
	for <grub-devel@gnu.org>; Fri, 13 Jun 2008 08:34:18 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to
	:subject:mime-version:content-type:content-transfer-encoding
	:content-disposition;
	bh=dcWv4QwIow/8ccKIFJIS8kB2pZaqhHgzjFY5O4/yPr8=;
	b=ScOPOuUBHEGr1JPQuV9V1qCuLUCTZSx9nzqRAy72szPPcpURyQpYY1OPM0BWvKUTU6
	iuYR8b6h/eO48Pzp0hOEUMWH99nMH03AMsm/5nsUJk+egzaUV1owoSHK75RZGCdszwTH
	q482kFlwRThBo7Uk5zrkogWSFyldt8Z0IC9Rk=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:mime-version:content-type
	:content-transfer-encoding:content-disposition;
	b=C0YZbmUiiolELj6SJ+i8yD/rAHz8oWBqVHPu7g6GSbBHBBxKaMvqBiED7rgq8stVA2
	5LiKBFI/fFiKGijy0Jsnq09VT9EMUx+6aVqAx0bFW4D+QQNd7jn1ErVOEybggKeHDqzw
	HhXGpFryzYeI2Z0RpKQG6REQJu4xwcu2BjgAs=
Received: by 10.114.183.20 with SMTP id g20mr3252687waf.77.1213371257936;
	Fri, 13 Jun 2008 08:34:17 -0700 (PDT)
Received: by 10.115.49.10 with HTTP; Fri, 13 Jun 2008 08:34:17 -0700 (PDT)
Message-ID: <275d2ee70806130834r54e97d41h44588683ae7c9f3@mail.gmail.com>
Date: Fri, 13 Jun 2008 17:34:17 +0200
From: "Michael Grunditz" <michael.grunditz@gmail.com>
To: grub-devel@gnu.org
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: riscos grub2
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
X-List-Received-Date: Fri, 13 Jun 2008 15:34:22 -0000

Hello

I have tried to compile riscos grub2 on linux/x86. I tried with a
arm-linux-gnu compiler and a arm-elf compiler.
Grub builds but when I try to run it I only get "Welcome to grub", then

b56c in function grub_env_find
..snip..
21a54b0 in shared library function.

The reason why I am doing this is because I try to port AROS to my riscpc.

Best regards

Michael Grunditz


