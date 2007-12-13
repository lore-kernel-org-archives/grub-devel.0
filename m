Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1J2dTA-0002vT-TF
	for mharc-grub-devel@gnu.org; Wed, 12 Dec 2007 21:06:36 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1J2dT8-0002vN-KG
	for grub-devel@gnu.org; Wed, 12 Dec 2007 21:06:34 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1J2dT6-0002ts-VN
	for grub-devel@gnu.org; Wed, 12 Dec 2007 21:06:34 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1J2dT6-0002tm-S3
	for grub-devel@gnu.org; Wed, 12 Dec 2007 21:06:32 -0500
Received: from py-out-1112.google.com ([64.233.166.179])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1J2dT6-0005LZ-Gd
	for grub-devel@gnu.org; Wed, 12 Dec 2007 21:06:32 -0500
Received: by py-out-1112.google.com with SMTP id a73so1320610pye.14
	for <grub-devel@gnu.org>; Wed, 12 Dec 2007 18:06:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	bh=fMDiP4vzbYgDz0XCvfxwvWYbNFUQXLKAuyZnn5EsCoM=;
	b=ghoSEpLeoEJgw8K0EEZ4ylYInLDeNRf4+F+JczFlSJRpCIh5EyWfLglqrnJAqnNU3uAP2VXxIp2vRmiJm/Mh/YP1dGJgidPwtQaGzRQdc+kTtG2NqjH87+mOdIUr+/FJDtpfKN9uutaQmeTwHIYuRIC3iPbE3oo3tjNz7ZOC9FA=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=Q8KyYH2KpKNL6o3h+Qbispit4mJEPYJQH4RBafX/+Qp9BnMUaQ90BhPbFmlD1d98kjLxB7h9mYim6K8x3LVPrzZUCeYoe+U0CRKXIm5Odigf1VkyptwrxHnKqlmVSV0Yj9iYOEc7IuuuXGvItU+OXeLWWrrXYD18zyrpPAR0oic=
Received: by 10.35.65.17 with SMTP id s17mr1575501pyk.19.1197511591804;
	Wed, 12 Dec 2007 18:06:31 -0800 (PST)
Received: by 10.35.123.19 with HTTP; Wed, 12 Dec 2007 18:06:31 -0800 (PST)
Message-ID: <ca0f59980712121806oaebdec7j8962e71f2169f3e1@mail.gmail.com>
Date: Thu, 13 Dec 2007 10:06:31 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <ca0f59980712120820p22622259q81540b9cd91094af@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <ca0f59980712010616p2791f2c0hb8e76ad9e9b9994e@mail.gmail.com>
	<20071206115646.GB13758@thorin>
	<ca0f59980712060813j54c94077s5b8e9d10b2ab2ed8@mail.gmail.com>
	<20071212153419.GA7962@thorin>
	<ca0f59980712120820p22622259q81540b9cd91094af@mail.gmail.com>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: Convert grub2 kernel core.img to linux kernel format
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
X-List-Received-Date: Thu, 13 Dec 2007 02:06:34 -0000

On second thoughts,the original patch is better, because lnxboot.img
works with core.img, which depends on boot.img, kernel.img and
grub-mkimage that exist only in i386-pc.

-- 
Bean


