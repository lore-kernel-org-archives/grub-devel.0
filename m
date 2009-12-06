Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NHLnY-0001XZ-Mm
	for mharc-grub-devel@gnu.org; Sun, 06 Dec 2009 13:25:32 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NHLnW-0001Wv-UV
	for grub-devel@gnu.org; Sun, 06 Dec 2009 13:25:30 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NHLnS-0001W0-Js
	for grub-devel@gnu.org; Sun, 06 Dec 2009 13:25:30 -0500
Received: from [199.232.76.173] (port=44413 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NHLnS-0001Vv-AD
	for grub-devel@gnu.org; Sun, 06 Dec 2009 13:25:26 -0500
Received: from 197.red-80-32-81.staticip.rima-tde.net ([80.32.81.197]:52905
	helo=mail.pina.cat) by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <carles@pina.cat>) id 1NHLnR-0004po-SI
	for grub-devel@gnu.org; Sun, 06 Dec 2009 13:25:26 -0500
Received: from pinux (82-45-164-87.cable.ubr06.hari.blueyonder.co.uk
	[82.45.164.87])
	by mail.pina.cat (Postfix) with ESMTP id A3F66288FBA35
	for <grub-devel@gnu.org>; Sun,  6 Dec 2009 19:25:24 +0100 (CET)
Received: by pinux (Postfix, from userid 1000)
	id 45DACC907C; Sun,  6 Dec 2009 18:25:33 +0000 (GMT)
Date: Sun, 6 Dec 2009 18:25:33 +0000
From: Carles Pina i Estany <carles@pina.cat>
To: grub-devel@gnu.org
Message-ID: <20091206182533.GB15091@pina.cat>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/1.5.20 (2009-06-14)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: gettext: commands/hdparm.c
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
X-List-Received-Date: Sun, 06 Dec 2009 18:25:31 -0000


Hello,

commands/hdparm.c has some grub_printf's:
  grub_printf ("Model:    \"%.40s\"\n", le16_to_char (tmp, &idw[27], 40));
  grub_printf ("Firmware: \"%.8s\"\n",  le16_to_char (tmp, &idw[23], 8));
  grub_printf ("Serial:   \"%.20s\"\n", le16_to_char (tmp, &idw[10], 20));

To have a proper alignment it needs to code something (dynamic "tab").

I could change it to:
  grub_printf (_("Model:\t\"%.40s\"\n"), le16_to_char (tmp, &idw[27], 40));
  grub_printf (_("Firmware:\t\"%.8s\"\n"),  le16_to_char (tmp, &idw[23], 8));
  grub_printf (_("Serial:\t\"%.20s\"\n"), le16_to_char (tmp, &idw[10], 20));

Or just don't translate Model/Firmware/Serial (leave like it's now)

Or do the dynamic coding that maybe it's not needed...

Thoughts?

-- 
Carles Pina i Estany
	http://pinux.info


