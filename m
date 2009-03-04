Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LepbL-0007B6-G7
	for mharc-grub-devel@gnu.org; Wed, 04 Mar 2009 06:49:27 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LepbJ-000792-VO
	for grub-devel@gnu.org; Wed, 04 Mar 2009 06:49:26 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LepbI-00077O-4C
	for grub-devel@gnu.org; Wed, 04 Mar 2009 06:49:25 -0500
Received: from [199.232.76.173] (port=58900 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LepbH-000771-PW
	for grub-devel@gnu.org; Wed, 04 Mar 2009 06:49:23 -0500
Received: from mail-bw0-f172.google.com ([209.85.218.172]:60976)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1LepbH-0004gQ-Bb
	for grub-devel@gnu.org; Wed, 04 Mar 2009 06:49:23 -0500
Received: by bwz20 with SMTP id 20so2772770bwz.42
	for <grub-devel@gnu.org>; Wed, 04 Mar 2009 03:49:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from
	:user-agent:mime-version:to:subject:references:in-reply-to
	:content-type:content-transfer-encoding;
	bh=eduYGQ9o3/lWYVACMgmRHOek/0veSutW8Fhbbc5lAYY=;
	b=KFckJjO2+yvfsMAef1eOfbadW5ZkciqYmkIYWMS6MGN7ZQMFxvxcOdVYHMr62X/sxl
	lttce9IVWeOIyb/GdJWk6Qj/zUdWVnHHr5YDJLxQOOo7N81uFhWIkrKHua7y1H3zN8hj
	Sx3EyKoMpfrZDwTninxrcAO8iTbQziTon9TP4=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:content-type:content-transfer-encoding;
	b=LbIiB29urklbfJwFdZzvZ5SaTaOffaaxD+mgzfdAybrQxdu0PsdMNd634/zFJC9phJ
	yEFh8+96xocKaoNHyWuo1tw2e3Witzu7EMuvjh7/bnR55F1bBc/DpMI4RyQidc3evN/Y
	GRnvL87euFsnd7EuFDypdcKxQtZslnfsQPAxo=
Received: by 10.223.114.68 with SMTP id d4mr8046023faq.86.1236167362018;
	Wed, 04 Mar 2009 03:49:22 -0800 (PST)
Received: from ?82.130.79.8? (ifw-public-dock-8-dhcp.ethz.ch [82.130.79.8])
	by mx.google.com with ESMTPS id g28sm11505527fkg.18.2009.03.04.03.49.21
	(version=SSLv3 cipher=RC4-MD5); Wed, 04 Mar 2009 03:49:21 -0800 (PST)
Message-ID: <49AE6AC1.1010500@gmail.com>
Date: Wed, 04 Mar 2009 12:49:21 +0100
From: phcoder <phcoder@gmail.com>
User-Agent: Thunderbird 2.0.0.19 (X11/20090105)
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <20090303.181527.200306325.davem@davemloft.net>	<49AE6990.6090805@nic.fi>
	<20090304.034651.00675428.davem@davemloft.net>
In-Reply-To: <20090304.034651.00675428.davem@davemloft.net>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH 5/7]: Add sparc64 loader implementation.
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
X-List-Received-Date: Wed, 04 Mar 2009 11:49:26 -0000

> 
> Sure, then powerpc needs the same.  I'll unify both sparc
> and powerpc in this way after my patches are added, promise :-)

If you need powerpc testing you can contact me. I can offer testing on 
iMac G3. But I'm not yet familiar with powerpc.
> 
> 
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel


-- 

Regards
Vladimir 'phcoder' Serbinenko


