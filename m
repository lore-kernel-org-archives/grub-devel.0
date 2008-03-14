Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JaGx3-0001kO-UP
	for mharc-grub-devel@gnu.org; Fri, 14 Mar 2008 16:56:29 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JaGx2-0001j9-SJ
	for grub-devel@gnu.org; Fri, 14 Mar 2008 16:56:28 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JaGx1-0001hj-Gd
	for grub-devel@gnu.org; Fri, 14 Mar 2008 16:56:28 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JaGx1-0001ha-A4
	for grub-devel@gnu.org; Fri, 14 Mar 2008 16:56:27 -0400
Received: from ti-out-0910.google.com ([209.85.142.191])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1JaGx1-0007qP-2g
	for grub-devel@gnu.org; Fri, 14 Mar 2008 16:56:27 -0400
Received: by ti-out-0910.google.com with SMTP id a20so1491132tia.10
	for <grub-devel@gnu.org>; Fri, 14 Mar 2008 13:56:23 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	bh=USPy69UFmAfcRcy5ObLLu6Y4l9PqW6rsMLfnBDgL8TY=;
	b=mUBtuw95/wzeUyfCJ6mx0r0guYnI4QOCFQaDhg5XoNu2SQZvnQcP3Wf4q0zpKxTlWWRf7woGtwlyGkpPMvtefVR82gmGxUxpO2duzvD6sz/69hOhJEaCRu73GNPvPluEtRZMzwvQMV7s3C+YncSdD8wQ1eE10I0P4jvf7H9Z0po=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=Nx2/ffZJ5RbTlApngoqCwu4fJrb6ossedYiloPjc4Yh/McKjtRAs4mEfr7g8SQfewtGlhe3pjlYiRgdxXwBmRhSKHGzSQR+GJVfBlP0YshxeUY4onCw5EvbTQPtIBCpSyLWscRdNWDAEZfs7rPRgdoHwPClCX1AcuGU/iQyksCI=
Received: by 10.110.10.11 with SMTP id 11mr3670943tij.3.1205528183185;
	Fri, 14 Mar 2008 13:56:23 -0700 (PDT)
Received: by 10.110.62.19 with HTTP; Fri, 14 Mar 2008 13:56:23 -0700 (PDT)
Message-ID: <ca0f59980803141356t5effec06te488f5d29df6fce0@mail.gmail.com>
Date: Sat, 15 Mar 2008 04:56:23 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <ca0f59980803141258p1674d139v3a068a9d67983e8c@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <ca0f59980803050049x2d88e6a0tc10b6e91dadc7e26@mail.gmail.com>
	<47D16136.1060705@nic.fi>
	<ca0f59980803090833i9ef132crbe0bbcd35adfed3a@mail.gmail.com>
	<ca0f59980803100853h67c73aeh8ffee0552e3fbc78@mail.gmail.com>
	<47D6F556.9040500@t-online.de>
	<ca0f59980803112226o24a602eyfafcb20151e7d37c@mail.gmail.com>
	<47D9B1CF.30801@t-online.de>
	<ca0f59980803132233l5d9f6b8em96e911bd7bca67b3@mail.gmail.com>
	<1205515683.2321.18.camel@dv>
	<ca0f59980803141258p1674d139v3a068a9d67983e8c@mail.gmail.com>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: [PATCH] cdrom access patch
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
X-List-Received-Date: Fri, 14 Mar 2008 20:56:29 -0000

Hi,

I have an idea, why not have both names, (hdN) and (cd), hopefully
this will make everyone happy.

-- 
Bean


