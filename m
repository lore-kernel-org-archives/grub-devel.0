Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NmYQN-00026V-9z
	for mharc-grub-devel@gnu.org; Tue, 02 Mar 2010 15:10:35 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NmYQL-00026G-NN
	for grub-devel@gnu.org; Tue, 02 Mar 2010 15:10:33 -0500
Received: from [140.186.70.92] (port=39554 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NmYQJ-000268-Cp
	for grub-devel@gnu.org; Tue, 02 Mar 2010 15:10:33 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <carles@pina.cat>) id 1NmYQI-0001Xx-Bn
	for grub-devel@gnu.org; Tue, 02 Mar 2010 15:10:31 -0500
Received: from relay1-v.mail.gandi.net ([217.70.178.75]:58382)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <carles@pina.cat>) id 1NmYQI-0001XF-7X
	for grub-devel@gnu.org; Tue, 02 Mar 2010 15:10:30 -0500
Received: from mail.pina.cat (197.Red-80-32-81.staticIP.rima-tde.net
	[80.32.81.197])
	by relay1-v.mail.gandi.net (Postfix) with ESMTP id 85F42362BE
	for <grub-devel@gnu.org>; Tue,  2 Mar 2010 21:10:26 +0100 (CET)
Received: from pinux (cpc2-hari6-0-0-cust86.hari.cable.virginmedia.com
	[82.45.164.87])
	by mail.pina.cat (Postfix) with ESMTPA id CFBD6288F2FE7
	for <grub-devel@gnu.org>; Tue,  2 Mar 2010 21:10:25 +0100 (CET)
Received: by pinux (Postfix, from userid 1000)
	id DD7CD89519F; Tue,  2 Mar 2010 20:10:23 +0000 (GMT)
Date: Tue, 2 Mar 2010 20:10:23 +0000
From: Carles Pina i Estany <carles@pina.cat>
To: The development of GNU GRUB <grub-devel@gnu.org>
Message-ID: <20100302201023.GA10685@pina.cat>
References: <1267557014.2403.6.camel@jordan-desktop>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <1267557014.2403.6.camel@jordan-desktop>
User-Agent: Mutt/1.5.20 (2009-06-14)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: [PATCH] Add missing dependencies to INSTALL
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
X-List-Received-Date: Tue, 02 Mar 2010 20:10:34 -0000


Hi,

On Mar/02/2010, Jordan Uggla wrote:
> Gettext and qemu ( for make-check ) are missing from INSTALL,

AFAIK gettext is not a requirement, is it?

If it's a requirement it could be just optional, but I would leave as a
requirement since I understand that gettext is mainly everywhere.


-- 
Carles Pina i Estany
	http://pinux.info


