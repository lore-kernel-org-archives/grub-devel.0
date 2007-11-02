Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Inxb8-0006rz-FR
	for mharc-grub-devel@gnu.org; Fri, 02 Nov 2007 10:34:10 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Inxb7-0006ru-DW
	for grub-devel@gnu.org; Fri, 02 Nov 2007 10:34:09 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Inxb4-0006r4-Sz
	for grub-devel@gnu.org; Fri, 02 Nov 2007 10:34:08 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Inxb4-0006qy-MD
	for grub-devel@gnu.org; Fri, 02 Nov 2007 10:34:06 -0400
Received: from nz-out-0506.google.com ([64.233.162.235])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <ghotcom@gmail.com>) id 1Inxb4-0006Mx-BF
	for grub-devel@gnu.org; Fri, 02 Nov 2007 10:34:06 -0400
Received: by nz-out-0506.google.com with SMTP id f1so650471nzc
	for <grub-devel@gnu.org>; Fri, 02 Nov 2007 07:34:04 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=beta;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:mime-version:content-type;
	bh=FGSAr09cJcJFq8Qnbty45Ybexzb+8DZqtNRI4BtYy3A=;
	b=p+K/nAqB31v9tNX5+j5DrcnyEGtuu2qCEmuo08Z13tvGzKUMHpIdXYtOEi0l6gLj5b+kwyJc8CSns65lS/HRIa/8lt2iwiu2pcfvXMtG80bIYcdpkJFfexVdk+K79ChV80lMlHKl+2NYWn9FHFJk8F2OFoUa7BDLqY+TOq/1Aao=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=beta;
	h=received:message-id:date:from:to:subject:mime-version:content-type;
	b=mBiXNmOh/BNX8tri8/JuUdJsIIkY3H0l/WTV/lHbvjvBoeV/kB0Al3mR+wt8mOeroK0QKxuyDmk1cyIn6R+GXZ1Ug6TsygWXh9CftU4TkS5sGiruKq57P26fx79RFGRlddAsP1TN6sA4HGAdEWlmPNI5Lxon9zUI5q7D3yqLbY0=
Received: by 10.115.55.1 with SMTP id h1mr1935288wak.1194014043415;
	Fri, 02 Nov 2007 07:34:03 -0700 (PDT)
Received: by 10.114.183.14 with HTTP; Fri, 2 Nov 2007 07:34:03 -0700 (PDT)
Message-ID: <1785e56c0711020734y32080ea0i3cd0d5a64eb103a1@mail.gmail.com>
Date: Fri, 2 Nov 2007 14:34:03 +0000
From: Ghotcom <ghotcom@gmail.com>
To: grub-devel@gnu.org
MIME-Version: 1.0
Content-Type: multipart/alternative; 
	boundary="----=_Part_14843_14597739.1194014043406"
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Compile Grub2 in pure 64 bits ?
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
X-List-Received-Date: Fri, 02 Nov 2007 14:34:09 -0000

------=_Part_14843_14597739.1194014043406
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

Hello folks!

I m trying to build Grub2 using a pure 64 bits compilation toolchain, and it
doesn t seem to work; i m getting this error in 'configure' : neither start
nor _start has been defined...(sort of).

Does someone know what the problem here is about ?

Any help apreciated.

------=_Part_14843_14597739.1194014043406
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

Hello folks!<br><br>I m trying to build Grub2 using a pure 64 bits compilation toolchain, and it doesn t seem to work; i m getting this error in &#39;configure&#39; : neither start nor _start has been defined...(sort of).<br>
<br>Does someone know what the problem here is about ?<br><br>Any help apreciated.<br><br>

------=_Part_14843_14597739.1194014043406--


