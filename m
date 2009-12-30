Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NQ8JV-0004E4-5T
	for mharc-grub-devel@gnu.org; Wed, 30 Dec 2009 18:50:49 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NQ8JT-0004Dz-W9
	for grub-devel@gnu.org; Wed, 30 Dec 2009 18:50:48 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NQ8JP-0004DP-4r
	for grub-devel@gnu.org; Wed, 30 Dec 2009 18:50:47 -0500
Received: from [199.232.76.173] (port=34613 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NQ8JP-0004DM-0d
	for grub-devel@gnu.org; Wed, 30 Dec 2009 18:50:43 -0500
Received: from mail-gx0-f224.google.com ([209.85.217.224]:55207)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bruce.dubbs@gmail.com>) id 1NQ8JO-0003u0-LD
	for grub-devel@gnu.org; Wed, 30 Dec 2009 18:50:42 -0500
Received: by gxk24 with SMTP id 24so11762840gxk.6
	for <grub-devel@gnu.org>; Wed, 30 Dec 2009 15:50:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from
	:user-agent:mime-version:to:subject:references:in-reply-to
	:content-type:content-transfer-encoding;
	bh=9rBjlwXz5qUXGmRTh8ZYCZA/Og/DBNxmQVP2Lm55dsc=;
	b=ldhaGva8KQ2nnzsWNck6InphQAmuTp/OdKBrylQyZ8ShDPrt/jugcKmAxtXPKpRItZ
	WgGu2J1arjX7/UL97Lh2VIYkNesVcGi6nn17bwF4QouBJrQlhvN7e3WzqD3CHmpY81iu
	0gWFin+riKUVIYV3i1CkQeFYvttq8eaEbtqYU=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:content-type:content-transfer-encoding;
	b=BKTm3dterf6nWoW8oLn/48X/73m7SAfRFSxZdR3pSsRxj2vXr0b0MRJtQHinorXX/I
	Oa6EMvQQ+555UbT35GMCWtGhSJXUOEHUCF4E/OVpV+d7AqnDuhaQcRoRNWBQhShgiagz
	LoCg/FJ8Om9HkXjTEWmXo6xYBXtvMM/VluY6k=
Received: by 10.101.180.14 with SMTP id h14mr5006427anp.175.1262217041774;
	Wed, 30 Dec 2009 15:50:41 -0800 (PST)
Received: from ?192.168.0.75? (cpe-24-174-183-197.satx.res.rr.com
	[24.174.183.197])
	by mx.google.com with ESMTPS id 8sm4918147ywg.34.2009.12.30.15.50.40
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Wed, 30 Dec 2009 15:50:40 -0800 (PST)
Message-ID: <4B3BE74F.1090403@gmail.com>
Date: Wed, 30 Dec 2009 17:50:39 -0600
From: Bruce Dubbs <bruce.dubbs@gmail.com>
User-Agent: Mozilla/5.0 (X11; U; Linux i686; en-US;
	rv:1.8.1.16) Gecko/20080722 SeaMonkey/1.1.11
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
References: <4B157A71.5060402@gmail.com>
	<4B1582CD.2020906@gmail.com>	<4B159518.8060709@gmail.com>
	<4B15A877.1080604@gmail.com>	<4B171489.4050009@gmail.com>
	<4B17A304.5000204@gmail.com>	<ea1996ba0912282027t6e7aef96q8d4d00ebd58b9417@mail.gmail.com>	<4B398DD5.3070804@gmail.com>	<ea1996ba0912282127l17bc365di41958c22750d250@mail.gmail.com>	<4B3B9BD4.3090800@gmail.com>
	<ea1996ba0912301535o358544bbq81f8982fe6a2a6f8@mail.gmail.com>
In-Reply-To: <ea1996ba0912301535o358544bbq81f8982fe6a2a6f8@mail.gmail.com>
Content-Type: text/plain; charset=ISO-8859-7; format=flowed
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: grub.info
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
X-List-Received-Date: Wed, 30 Dec 2009 23:50:48 -0000

Bruce O. Benson wrote:

> If the brz repo guys want to use another manual, then perhaps the wiki page
> could be moved to "QuickStart" or something fitting.

Ideally, the wiki 'Manual' page and the info document would track each 
other.  I don't know how copyright issues would be handled though.

   -- Bruce Dubbs


