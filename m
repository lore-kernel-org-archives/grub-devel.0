Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JWn8p-00080u-6K
	for mharc-grub-devel@gnu.org; Wed, 05 Mar 2008 01:30:15 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JWn8n-00080B-GT
	for grub-devel@gnu.org; Wed, 05 Mar 2008 01:30:13 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JWn8l-0007zv-1U
	for grub-devel@gnu.org; Wed, 05 Mar 2008 01:30:12 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JWn8k-0007zs-SX
	for grub-devel@gnu.org; Wed, 05 Mar 2008 01:30:10 -0500
Received: from ti-out-0910.google.com ([209.85.142.190])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1JWn8k-0006OY-8B
	for grub-devel@gnu.org; Wed, 05 Mar 2008 01:30:10 -0500
Received: by ti-out-0910.google.com with SMTP id a20so1690584tia.10
	for <grub-devel@gnu.org>; Tue, 04 Mar 2008 22:30:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	bh=yoqwjD8NcObinMvg+2IXlOfSKMZVP82whGgN+5DMdqM=;
	b=GDONszO7qlZoEK6cblTXYZVcnUorM6Df53PJfvR64gFCRk7hMBSNjn/GLpzomwHE8EpzLwkIS+zlL3SZuXP/HMQfv/u98lxd/uxZ01/RbQvaKOAaH9c5t6nEqCKNaxEN+VeVxAxrIMW9sPOnRlolU970DMyH1p6Fe5OCASRRBso=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=KV24XnhzjziZBTa7obCtLqD1zLQwh3zCHi7TCG+PECvrcGku065wse1n3kVNZUpzh9MqMVMOcDhvSK/z91NAQ6OOJD99QjlKiA3dGE9OFIIbftKyAbaCEuAdKZXTk8AlFejJuGWqHium5Qs8BUES70bkysLiBPCU73Dgm6xEvBs=
Received: by 10.110.32.9 with SMTP id f9mr247086tif.26.1204698607577;
	Tue, 04 Mar 2008 22:30:07 -0800 (PST)
Received: by 10.110.20.10 with HTTP; Tue, 4 Mar 2008 22:30:07 -0800 (PST)
Message-ID: <ca0f59980803042230s1fce887cvb63e9549e8620ffa@mail.gmail.com>
Date: Wed, 5 Mar 2008 14:30:07 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <20080303205521.GB22431@thorin>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <ca0f59980802242255w2189d241s4d317522121f8f48@mail.gmail.com>
	<ca0f59980802280814w2eb2c57h3c7129ddf458e12a@mail.gmail.com>
	<20080228165859.GA26926@thorin> <200802282329.14736.okuji@enbug.org>
	<ca0f59980803020010v2ee0bacey29182774bdc4de2b@mail.gmail.com>
	<20080303205521.GB22431@thorin>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: [PATCH] Handling command line option for core.img and g2ldr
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
X-List-Received-Date: Wed, 05 Mar 2008 06:30:13 -0000

Committed.

-- 
Bean


