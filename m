Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Csk8Q-00035t-BE
	for mharc-grub-devel@gnu.org; Sun, 23 Jan 2005 10:58:42 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Csk8L-00034k-69
	for grub-devel@gnu.org; Sun, 23 Jan 2005 10:58:37 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Csk8D-00030v-Ci
	for grub-devel@gnu.org; Sun, 23 Jan 2005 10:58:30 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Csk89-0002rb-OW
	for grub-devel@gnu.org; Sun, 23 Jan 2005 10:58:25 -0500
Received: from [217.12.11.32] (helo=smtp001.mail.ukl.yahoo.com)
	by monty-python.gnu.org with smtp (Exim 4.34) id 1CsjdE-00065K-9k
	for grub-devel@gnu.org; Sun, 23 Jan 2005 10:26:28 -0500
Received: from unknown (HELO ?192.168.0.2?) (subdino2004@83.194.38.78 with
	plain)
	by smtp001.mail.ukl.yahoo.com with SMTP; 23 Jan 2005 15:26:27 -0000
Message-ID: <41F3C223.7050204@yahoo.fr>
Date: Sun, 23 Jan 2005 16:26:27 +0100
From: Vincent Pelletier <subdino2004@yahoo.fr>
User-Agent: Debian Thunderbird 1.0 (X11/20050116)
X-Accept-Language: en-us, en
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <200501231528.59397.okuji@enbug.org> <41F3BD77.8040706@list.ru>
In-Reply-To: <41F3BD77.8040706@list.ru>
X-Enigmail-Version: 0.90.0.0
X-Enigmail-Supports: pgp-inline, pgp-mime
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
Subject: Re: config file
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
X-List-Received-Date: Sun, 23 Jan 2005 15:58:38 -0000

-----BEGIN PGP SIGNED MESSAGE-----
Hash: SHA1

Serbinenko Vladimir wrote:
| Let me please realise it as now I'm writing scripting and there is
| nearly no difference between functions and menu entries

Maybe menu entries could be "exported functions", like entry points in
modules, which could call "private" entries which would automate some
tasks and could be shared among entries.

Vincent Pelletier
-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.2.5 (GNU/Linux)
Comment: Using GnuPG with Thunderbird - http://enigmail.mozdev.org

iD8DBQFB88IjFEQoKRQyjtURAiHMAJ0f4og5Zh7in8ejxOcPGac4m5CFCACgiLxS
ue7QpSYIuva0hS5Q/HBlaEA=
=gxBq
-----END PGP SIGNATURE-----


