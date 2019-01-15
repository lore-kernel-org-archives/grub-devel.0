Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1gjPwl-0005zg-2J
	for mharc-grub-devel@gnu.org; Tue, 15 Jan 2019 09:44:07 -0500
Received: from eggs.gnu.org ([209.51.188.92]:44335)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <webmaster@agowa338.de>) id 1gjPwi-0005yP-9L
	for grub-devel@gnu.org; Tue, 15 Jan 2019 09:44:05 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <webmaster@agowa338.de>) id 1gjPwh-0001Op-Ci
	for grub-devel@gnu.org; Tue, 15 Jan 2019 09:44:04 -0500
Received: from mx01.frank.fyi ([2a02:c207:2009:9794::1]:56216
	helo=mail.frank.fyi) by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <webmaster@agowa338.de>) id 1gjPwh-0001Mi-6a
	for grub-devel@gnu.org; Tue, 15 Jan 2019 09:44:03 -0500
Received: by mail.frank.fyi (Postfix, from userid 1001)
	id E28E911202F1; Tue, 15 Jan 2019 15:43:59 +0100 (CET)
Date: Tue, 15 Jan 2019 15:43:59 +0100
From: grub-devel@agowa338.de
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH] Re: MKPasswd idempotency patch
Message-ID: <20190115144359.q6qhmhvuzqyxfz36@agowa338.de>
References: <20181225110112.jwuncn5mh52ddsmg@agowa338.de>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20181225110112.jwuncn5mh52ddsmg@agowa338.de>
User-Agent: NeoMutt/20180716
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2a02:c207:2009:9794::1
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 15 Jan 2019 14:44:05 -0000

Hello,

just wanted to ask, if this patch got unnoticed, or if I just have to wait a bit longer for a response.
This is my first time submitting a patch to the grub project, so please bear with me ;-)

Best,
Klaus Frank

On Tue, Dec 25, 2018 at 12:01:12PM +0100, grub-devel@agowa338.de wrote:
> Hello,
> 
> I want to use grub-mkpasswd inside of a ansible playbook, therefore a idempotency or check feature is required.
> Without it, there is no posibility to verify, that the configuration is already inplace.
> Therefore I want to suggest implementing the attached changes.
> The simplest one I was thinking of, is grub-mkpasswd allowing to specify a salt and comparing the results.
> My patch also introduces a quiet mode, that basically suppresses all prompts and only expects the password to be entered/piped in once. It also changes the output slightly to not inlcude the `PBKDF2 hash of your password is `-part.
> 
> The patch is attached to this mail.
> 
> Best,
> Klaus Frank


> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel


