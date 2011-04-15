Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1QB5Mg-0001Wa-Da
	for mharc-grub-devel@gnu.org; Sat, 16 Apr 2011 09:16:42 -0400
Received: from eggs.gnu.org ([140.186.70.92]:49249)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <fpm@fpmurphy.com>) id 1QAlYm-0004zr-Rf
	for grub-devel@gnu.org; Fri, 15 Apr 2011 12:07:53 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <fpm@fpmurphy.com>) id 1QAlYj-00033H-3O
	for grub-devel@gnu.org; Fri, 15 Apr 2011 12:07:52 -0400
Received: from caiajhbdcbef.dreamhost.com ([208.97.132.145]:36963
	helo=homiemail-a1.g.dreamhost.com)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <fpm@fpmurphy.com>) id 1QAlYi-000332-Q6
	for grub-devel@gnu.org; Fri, 15 Apr 2011 12:07:48 -0400
Received: from homiemail-a1.g.dreamhost.com (localhost [127.0.0.1])
	by homiemail-a1.g.dreamhost.com (Postfix) with ESMTP id CACD434806E
	for <grub-devel@gnu.org>; Fri, 15 Apr 2011 09:07:46 -0700 (PDT)
DomainKey-Signature: a=rsa-sha1; c=nofws; d=fpmurphy.com; h=message-id:date
	:from:mime-version:to:subject:content-type:
	content-transfer-encoding; q=dns; s=fpmurphy.com; b=dgA1Uy+s1SkP
	8xbvtUXP/u5R3hUdWzJ6eZf7gGiYgWOr2xk7FLCGo2/VWD2hzvsC2XuEvEk6XjOV
	0aGvctELy39SJyrvSZnZ+Kj3mJ2ftdVwKPuMFMK9dI4lIRzbJJurZdFyEFgoYsB3
	hJ+Z+yvPhfKm1o45mDEuogRGSzQO2hI=
DKIM-Signature: v=1; a=rsa-sha1; c=relaxed; d=fpmurphy.com; h=message-id
	:date:from:mime-version:to:subject:content-type:
	content-transfer-encoding; s=fpmurphy.com; bh=v8vp55IZafX5xTHHs+
	yKsed0TYE=; b=htizLSlnMM7vCgF65nItaYkbe+KMT67Nr95vXONomYKa0LerVb
	ev4yWxofOPsmu68boBAn11oJrnbTryY0o/Kw9LIqKOM/BZfOVqo1bhpUid8FqlCj
	Wmqs8+nbUQKWgDvVLNyXsbDR+UHhZHfdtjDuXVebWLK43CFaSNBVDbekQ=
Received: from [192.168.0.116] (179.137.205.68.cfl.res.rr.com [68.205.137.179])
	(using TLSv1 with cipher AES256-SHA (256/256 bits))
	(No client certificate requested)
	(Authenticated sender: fpm@fpmurphy.com)
	by homiemail-a1.g.dreamhost.com (Postfix) with ESMTPSA id 9FFDF348062
	for <grub-devel@gnu.org>; Fri, 15 Apr 2011 09:07:46 -0700 (PDT)
Message-ID: <4DA86D51.8000501@fpmurphy.com>
Date: Fri, 15 Apr 2011 12:07:45 -0400
From: "Finnbarr P. Murphy" <fpm@fpmurphy.com>
User-Agent: Mozilla/5.0 (Windows; U; Windows NT 6.1; en-US;
	rv:1.9.2.15) Gecko/20110303 Thunderbird/3.1.9
MIME-Version: 1.0
To: grub-devel@gnu.org
Subject: Re: Grub2 EFI: Image loading from USB takes too long
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
X-Received-From: 208.97.132.145
X-Mailman-Approved-At: Sat, 16 Apr 2011 09:16:40 -0400
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 15 Apr 2011 16:07:53 -0000

This problem is also present on ext3 and ext4

- F

