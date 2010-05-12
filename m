Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OCGiH-0004dA-EA
	for mharc-grub-devel@gnu.org; Wed, 12 May 2010 14:31:21 -0400
Received: from [140.186.70.92] (port=54715 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OCGiD-0004Xm-QL
	for grub-devel@gnu.org; Wed, 12 May 2010 14:31:18 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <cpghost@cordula.ws>) id 1OCGiC-0005sL-GB
	for grub-devel@gnu.org; Wed, 12 May 2010 14:31:17 -0400
Received: from mail-ew0-f216.google.com ([209.85.219.216]:37416)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <cpghost@cordula.ws>) id 1OCGiC-0005rV-Bd
	for grub-devel@gnu.org; Wed, 12 May 2010 14:31:16 -0400
Received: by ewy8 with SMTP id 8so246180ewy.8
	for <grub-devel@gnu.org>; Wed, 12 May 2010 11:31:12 -0700 (PDT)
MIME-Version: 1.0
Received: by 10.213.68.129 with SMTP id v1mr3503569ebi.1.1273689072341; Wed, 
	12 May 2010 11:31:12 -0700 (PDT)
Received: by 10.213.30.20 with HTTP; Wed, 12 May 2010 11:31:12 -0700 (PDT)
X-Originating-IP: [93.203.44.168]
Date: Wed, 12 May 2010 20:31:12 +0200
Message-ID: <AANLkTilP6B7FC_-a5ag1JbwqlEaDUY7RJ74Jjs34H1GM@mail.gmail.com>
From: "C. P. Ghost" <cpghost@cordula.ws>
To: grub-devel@gnu.org
Content-Type: text/plain; charset=ISO-8859-1
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: grub-mkrescue without --image-type=floppy?
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 12 May 2010 18:31:19 -0000

Hello,

GRUB2 newbie here, so sorry if it is the wrong list or a FAQ.

How does one create a floppy image with grub-mkrescue?

Old documentation says that there's a --image-type=floppy
option, but it isn't there on grub-1.98. Do I have to use the
grub-mkrescue script from an older version (say, grub-1.96)
to create floppy images, or is there a better way?

Thanks,
-cpghost.

-- 
Cordula's Web. http://www.cordula.ws/

