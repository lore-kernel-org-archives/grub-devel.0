Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1QW4ih-0004jw-GJ
	for mharc-grub-devel@gnu.org; Mon, 13 Jun 2011 06:50:11 -0400
Received: from eggs.gnu.org ([140.186.70.92]:60704)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <yannubuntu@gmail.com>) id 1QW4ie-0004iH-JQ
	for grub-devel@gnu.org; Mon, 13 Jun 2011 06:50:09 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <yannubuntu@gmail.com>) id 1QW4id-0004rN-Bw
	for grub-devel@gnu.org; Mon, 13 Jun 2011 06:50:08 -0400
Received: from mail-px0-f179.google.com ([209.85.212.179]:63351)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <yannubuntu@gmail.com>) id 1QW4id-0004pr-1e
	for grub-devel@gnu.org; Mon, 13 Jun 2011 06:50:07 -0400
Received: by pxi2 with SMTP id 2so2565953pxi.38
	for <grub-devel@gnu.org>; Mon, 13 Jun 2011 03:50:05 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:date:message-id:subject:from:to
	:content-type; bh=i2vIU8DuJSBbaZb4qQbcO6/m4TEIibBqlVMezp7cBIM=;
	b=bLoPQ0OWPjcdNstUfinmrjcY4Fdjz7xB9sRiXv4+YomFQRvawP4kqcWUK/fVe7CG+b
	etOKi9a1Pv84iNIdagV5f5Mt67lWSYB/f5Ts+l5y+xajjvD35IFxhZAIsHWlE+gKKOne
	fBFqcpmnZsyvEvlJ9XcVMGVQm6ruLKd4BYXGk=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:date:message-id:subject:from:to:content-type;
	b=b5V287yU0TaywS7NCPC9d8Z0GsMUKQhZN/vFT49Fc0tBxW4JegiFMLU6aXN3WPsodj
	y3EpIYOPqgojOL+obNzLIL+6BQPNcl+8FKp9lv5lHTpg2YLlHjCwxcTzDqnHuapuy9Yb
	SK5HyBj9ChFXh7RBbt3PQlo1Qnp3944tsbd9E=
MIME-Version: 1.0
Received: by 10.68.27.130 with SMTP id t2mr2137055pbg.230.1307962205495; Mon,
	13 Jun 2011 03:50:05 -0700 (PDT)
Received: by 10.68.48.226 with HTTP; Mon, 13 Jun 2011 03:50:05 -0700 (PDT)
Date: Mon, 13 Jun 2011 19:50:05 +0900
Message-ID: <BANLkTimYbCUBZJJWF1Vp8+UfLqr4DqaegQ@mail.gmail.com>
Subject: os-prober does not detect Windows if there is a /boot folder in the
	Windows partition
From: "yannubuntu@gmail.com" <yannubuntu@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Received-From: 209.85.212.179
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
X-List-Received-Date: Mon, 13 Jun 2011 10:50:10 -0000

Dear all,

do you know if this bug has been corrected in GRUB 1.99 ?
https://bugs.launchpad.net/ubuntu/+source/grub2/+bug/796531

Regards
~Yann

