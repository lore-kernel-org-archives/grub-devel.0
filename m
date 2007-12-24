Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1J6gp8-0000MW-VV
	for mharc-grub-devel@gnu.org; Mon, 24 Dec 2007 01:30:03 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1J6gp6-0000JG-Hy
	for grub-devel@gnu.org; Mon, 24 Dec 2007 01:30:00 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1J6gp4-0000Ha-CA
	for grub-devel@gnu.org; Mon, 24 Dec 2007 01:29:59 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1J6gp4-0000HV-56
	for grub-devel@gnu.org; Mon, 24 Dec 2007 01:29:58 -0500
Received: from py-out-1112.google.com ([64.233.166.182])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1J6gp3-0002Hc-UM
	for grub-devel@gnu.org; Mon, 24 Dec 2007 01:29:58 -0500
Received: by py-out-1112.google.com with SMTP id a73so3119480pye.14
	for <grub-devel@gnu.org>; Sun, 23 Dec 2007 22:29:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	bh=bgISOlyongVdbEE0+YHTyVCx/BHuU1T2R5e4ambbAhA=;
	b=k+33MR3jTKKuU7elbDbLxqqwxSC9tx8F4hQtaaJ2ZpBxSts99ZkYs+jm/Qt6h4KcLiiFnhdDt1kWa5ykT/20960fxbqq0BZEl6DIin7vhrKyFtoK1z3Jn+0xut0n/d3VQsWfNgsR0CPrftBKn902rzmnwkQi1aooVtQFcS3Tmus=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=auFH2aBh19amUDmlPpXDEWP1pCUitB8vhrJ/5nrdzPD4AKl69XeHeUP/0fZRSQGEvENveMsbOONhO7wCvCOreM1MRVP4OsjYpv4OSdv7WDc/QHTncZSRe9AaSEzmLT8FEVY80Ax+Re8pwH9PSZ1L+7U8s3iaRNGstPHLYikL3fg=
Received: by 10.35.40.10 with SMTP id s10mr5106423pyj.41.1198477797215;
	Sun, 23 Dec 2007 22:29:57 -0800 (PST)
Received: by 10.35.76.20 with HTTP; Sun, 23 Dec 2007 22:29:57 -0800 (PST)
Message-ID: <ca0f59980712232229t62480044k8fe037e2a1734b7a@mail.gmail.com>
Date: Mon, 24 Dec 2007 14:29:57 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <20071223221537.GA6422@thorin>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <1198115466.4414.42.camel@dv> <20071223221537.GA6422@thorin>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: git mirror available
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
X-List-Received-Date: Mon, 24 Dec 2007 06:30:01 -0000

I guess we could put the mirror in a public hosting, such as:

http://repo.or.cz/

so that it's more reliable.

-- 
Bean


