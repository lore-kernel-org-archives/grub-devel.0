Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LJAga-0001vq-K2
	for mharc-grub-devel@gnu.org; Sat, 03 Jan 2009 12:53:20 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LJAgY-0001vl-OB
	for grub-devel@gnu.org; Sat, 03 Jan 2009 12:53:18 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LJAgX-0001vZ-MU
	for grub-devel@gnu.org; Sat, 03 Jan 2009 12:53:18 -0500
Received: from [199.232.76.173] (port=53714 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LJAgX-0001vW-HG
	for grub-devel@gnu.org; Sat, 03 Jan 2009 12:53:17 -0500
Received: from wa-out-1112.google.com ([209.85.146.179]:54499)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1LJAgX-00070F-6f
	for grub-devel@gnu.org; Sat, 03 Jan 2009 12:53:17 -0500
Received: by wa-out-1112.google.com with SMTP id j32so3896458waf.26
	for <grub-devel@gnu.org>; Sat, 03 Jan 2009 09:53:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to
	:subject:mime-version:content-type:content-transfer-encoding
	:content-disposition;
	bh=qiqJ0YT/kW0PTirjlGbWkI6l7j0dep4r7tQk6r4UN38=;
	b=KjDcXUt2Z1skM1uoWT0ZEOU+T0oiJg2pWpc7yJYVmcotvLjoPMg+FkAYXR35VbIMMy
	rkft37gcgvUVcOPOQOXMATlKn82SWGYnJkxUAFcUPNb0l+vm3wY5JYOnA+XBa4DFNqha
	W2E44QmCdC1t/O9cRF558JGoqMvrWvr3Mkm0s=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:mime-version:content-type
	:content-transfer-encoding:content-disposition;
	b=naG7N+9PEFEC+CF6oYBt+RfLhtzEeVx9fU17jQGzg/XtfCMvlkk0EXUTUvqwtzoSAv
	PMKIvPsmeIsEqlpgNkL0vSH0uCIPFXZdkbDtM1QsY5ZWgp1Eg2GM760c2of3H2Bhl4Ef
	FDh+LqgA5JCwgCusYcjOrGBC06J5KLcvvTLLc=
Received: by 10.114.24.5 with SMTP id 5mr12600870wax.106.1231005196315;
	Sat, 03 Jan 2009 09:53:16 -0800 (PST)
Received: by 10.114.13.4 with HTTP; Sat, 3 Jan 2009 09:53:16 -0800 (PST)
Message-ID: <ca0f59980901030953p45c5345el2c323a7c9cf3f62f@mail.gmail.com>
Date: Sun, 4 Jan 2009 01:53:16 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Problem with fonts in different width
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
X-List-Received-Date: Sat, 03 Jan 2009 17:53:19 -0000

Hi,

Unicode characters are split into two sizes, 16x16 and 16x8, and are
stored in different files, for example:

f16.pcf.gz
-efont-fixed-medium-r-normal--16-160-75-75-c-160-iso10646-1

h16.pcf.gz
-efont-fixed-medium-r-normal--16-160-75-75-c-80-iso10646-1

They can be converted to f16.pf2 and h16.pf2. However, only one font
can be active at at time. So if we use both full and half width
characters, some of them is not displayed properly. The pf2 format
seems to allow different font widths. Perhaps the converter should
allow multiple input, so that we can merge the two fonts into one pf2
?

-- 
Bean


