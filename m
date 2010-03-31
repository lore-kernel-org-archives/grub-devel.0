Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Nwx1O-00005C-96
	for mharc-grub-devel@gnu.org; Wed, 31 Mar 2010 08:27:46 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Nwx1L-0008Uv-Ih
	for grub-devel@gnu.org; Wed, 31 Mar 2010 08:27:43 -0400
Received: from [140.186.70.92] (port=44564 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Nwx1J-0008Qy-9J
	for grub-devel@gnu.org; Wed, 31 Mar 2010 08:27:42 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <casey.mcginty@gmail.com>) id 1Nwx1H-0005Qq-TP
	for grub-devel@gnu.org; Wed, 31 Mar 2010 08:27:41 -0400
Received: from mail-qy0-f194.google.com ([209.85.221.194]:34805)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <casey.mcginty@gmail.com>) id 1Nwx1H-0005QN-Qu
	for grub-devel@gnu.org; Wed, 31 Mar 2010 08:27:39 -0400
Received: by qyk32 with SMTP id 32so26392qyk.12
	for <grub-devel@gnu.org>; Wed, 31 Mar 2010 05:27:38 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:from:date:received
	:message-id:subject:to:content-type;
	bh=0QqYDlFmLrq35AxBeQ/Tj/dg6SLVmyeeKDoj9k8h0z0=;
	b=a4QDaZklST+2N9r04ff4NINc1nyewR6w0+wQcTdloShzo4fQcm/kCChgeoFzeJnZKr
	1DiN0F2gJBAkRY8j0/pkBMVuARI8v4JUwSysy0Xgc4tmPztZPv9fSbmOKzZnP9B1ixN6
	/kcve1XOXG3lRpOlmzn9iUIkEjWte772LmUFY=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:from:date:message-id:subject:to:content-type;
	b=knRQ7FdrsWJSY4mwEMJ/Nad7lnOEVuV/V2jIQc7qp1U6++De5YaBf5YFIwII0Y0KUP
	YkrqTez/9SDn1coVTeeGrb6/DBgfmWGefjTFRs3de8bVP/6tLOW1M4YyTbPGrApeq7WI
	1FQPostTci5P7GsSpEx7qHGkuc3Lzw3SiYt0k=
MIME-Version: 1.0
Received: by 10.229.233.202 with HTTP; Wed, 31 Mar 2010 05:27:17 -0700 (PDT)
From: Casey McGinty <casey.mcginty@gmail.com>
Date: Wed, 31 Mar 2010 02:27:17 -1000
Received: by 10.229.211.75 with SMTP id gn11mr1700079qcb.34.1270038457549; 
	Wed, 31 Mar 2010 05:27:37 -0700 (PDT)
Message-ID: <g2wae3f58471003310527uca19e85bpe6ecd68239121789@mail.gmail.com>
To: grub-devel@gnu.org
Content-Type: multipart/alternative; boundary=0016361e899c1d3616048317df8b
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Disable grub2 from writing to HDD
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
X-List-Received-Date: Wed, 31 Mar 2010 12:27:44 -0000

--0016361e899c1d3616048317df8b
Content-Type: text/plain; charset=ISO-8859-1

Hi,

I'm running a flash-based system w/ grub2. I do not want grub2 writing to my
boot partition? How can I prevent the grubenv file from being written in any
(and all) cases?

Thank you.
Casey McGinty

--0016361e899c1d3616048317df8b
Content-Type: text/html; charset=ISO-8859-1

Hi,<br><br>I&#39;m running a flash-based system w/ grub2. I do not want grub2 writing to my boot partition? How can I prevent the grubenv file from being written in any (and all) cases?<br><br>Thank you.<br>Casey McGinty<br>


--0016361e899c1d3616048317df8b--


