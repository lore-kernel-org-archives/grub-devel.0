Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NHmOM-0003wm-Id
	for mharc-grub-devel@gnu.org; Mon, 07 Dec 2009 17:49:18 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NHmOK-0003ty-G6
	for grub-devel@gnu.org; Mon, 07 Dec 2009 17:49:16 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NHmOF-0003nW-Oa
	for grub-devel@gnu.org; Mon, 07 Dec 2009 17:49:16 -0500
Received: from [199.232.76.173] (port=47141 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NHmOF-0003nG-J7
	for grub-devel@gnu.org; Mon, 07 Dec 2009 17:49:11 -0500
Received: from mail-yw0-f196.google.com ([209.85.211.196]:44634)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bruce.dubbs@gmail.com>) id 1NHmOF-0006mL-EC
	for grub-devel@gnu.org; Mon, 07 Dec 2009 17:49:11 -0500
Received: by ywh34 with SMTP id 34so4720955ywh.1
	for <grub-devel@gnu.org>; Mon, 07 Dec 2009 14:49:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from
	:user-agent:mime-version:to:subject:references:in-reply-to
	:content-type:content-transfer-encoding;
	bh=zVJFXFtom/nu73GOXZiovjZ+ef4ZE9X/QGKOKuMgof0=;
	b=T/G031Lxs8+De+3AtVc4kWE14DTKcN66gffw1Efj6PHeM0nw+bl+88EKcsfunuZO+j
	F26F1rIBlxNG7JaoGqMnOZEsF3ekmcELgCDyH1DTIw6d0ycpDH2nrKp59rlszLeHySow
	Uc2nbJmrgI+1JFcIab808AI5+Yp1zGzILa62E=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:content-type:content-transfer-encoding;
	b=xKkj4tMpvqg8TuEx8kl0kRWgYfdbDXgMsoZCO33qA3TgsVpsvRu3Zu4Az5HtnvTh8Q
	rGIusX5kxCf0yffCZBPpeiudy+sIE4njaYz+u11y0UzImiucA/6RNJuHLDhf8rPEV6dq
	e5TiWcu1RSrPqIWhuB+kywf2XKq2yHoc/QzVA=
Received: by 10.101.177.33 with SMTP id e33mr3034513anp.181.1260226150605;
	Mon, 07 Dec 2009 14:49:10 -0800 (PST)
Received: from ?192.168.0.75? (cpe-66-69-97-231.satx.res.rr.com [66.69.97.231])
	by mx.google.com with ESMTPS id 9sm2745833yxf.5.2009.12.07.14.49.09
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Mon, 07 Dec 2009 14:49:09 -0800 (PST)
Message-ID: <4B1D8664.4070403@gmail.com>
Date: Mon, 07 Dec 2009 16:49:08 -0600
From: Bruce Dubbs <bruce.dubbs@gmail.com>
User-Agent: Mozilla/5.0 (X11; U; Linux i686; en-US;
	rv:1.8.1.16) Gecko/20080722 SeaMonkey/1.1.11
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
References: <4B1D3D7E.5000909@gmail.com> <4B1D5C89.8080104@gmail.com>
	<4B1D6AB9.8070105@gmail.com>
In-Reply-To: <4B1D6AB9.8070105@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: autogen.sh warnings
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
X-List-Received-Date: Mon, 07 Dec 2009 22:49:17 -0000

I've been looking at autogen.sh some more.

Does anyone know why the lines:

# FIXME: automake doesn't like that there's no Makefile.am
automake -a -c -f || true

are present at all?  Since there is no Makefile.am, it looks like 
automake only creates a few files and aborts.

Doing an experiment, I checked out a new version of trunk twice.  In 
both cases I ran md5sum on all the files in the top level directory.  In 
case 1, I didn't change anything and ran autogen.sh and then ran md5sum
again.  In case 2, I commented out the automake line above.

As you can see below, automake only adds standard 'config.guess', 
'config.sub', and 'missing' scripts.

The real purpose of automake is to create a Makefile.in for configure. 
GRUB doesn't use it for that.  Is there any reason to not just add the 
three files to the bzr repository and remove the automake line from 
autogen.sh?

Along with the other changes I proposed, it would create a really clean 
build process.

   -- Bruce

Case 1:

 > b30696711539bc73520a58a595d488d3  DISTLIST
10a12
 > 7e34eb2ddac5ca0b3a0852302ef0970d  aclocal.m4
11a14,17
 > f9410e9a94fc672046d4997ecf1b69c9  config.guess
 > 55061a86b93fd314344c7f41a9662db9  config.h.in
 > acb6cfae431c5ce7b2319cd668c86555  config.sub
 > 904614dd3a3ea6442432dba9b20062df  configure
25a32,34
 > 0afce91a3daa1fdc32ee36370c1129dd  install-sh
 > 6c12e662cd14b9b276338ec99c6ef3a7  md5sums
 > 9d9668fb32d0542b712be2c34ca79bd7  missing
26a36
 > 1ded054093de910d9786c62bc4fe8cc6  stamp-h.in

Case 2:

3a4
 > b30696711539bc73520a58a595d488d3  DISTLIST
10a12
 > 7e34eb2ddac5ca0b3a0852302ef0970d  aclocal.m4
12a15,16
 > 55061a86b93fd314344c7f41a9662db9  config.h.in
 > 904614dd3a3ea6442432dba9b20062df  configure
26a31
 > 29505be85d45d8a9b0a5fd3478ff6887  md5sums
27a33
 > 1ded054093de910d9786c62bc4fe8cc6  stamp-h.in




