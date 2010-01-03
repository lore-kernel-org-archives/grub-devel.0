Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NRTaz-00051K-9V
	for mharc-grub-devel@gnu.org; Sun, 03 Jan 2010 11:46:25 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NRTax-0004yi-Kr
	for grub-devel@gnu.org; Sun, 03 Jan 2010 11:46:23 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NRTau-0004tK-18
	for grub-devel@gnu.org; Sun, 03 Jan 2010 11:46:23 -0500
Received: from [199.232.76.173] (port=33735 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NRTat-0004t8-QJ
	for grub-devel@gnu.org; Sun, 03 Jan 2010 11:46:19 -0500
Received: from xvm-190-8.ghst.net ([217.70.190.8]:54434 helo=aybabtu.com)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh-ml@aybabtu.com>) id 1NRTat-0000dj-GL
	for grub-devel@gnu.org; Sun, 03 Jan 2010 11:46:19 -0500
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh-ml@aybabtu.com>) id 1NRTap-0002Ek-C0
	for grub-devel@gnu.org; Sun, 03 Jan 2010 17:46:15 +0100
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh-ml@aybabtu.com>) id 1NRTao-0005Rs-Qg
	for grub-devel@gnu.org; Sun, 03 Jan 2010 17:46:14 +0100
Date: Sun, 3 Jan 2010 17:46:14 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Message-ID: <20100103164614.GE27698@thorin>
References: <4B3F42EC.1010100@labri.fr> <20100102153738.GX5847@riva.ucam.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20100102153738.GX5847@riva.ucam.org>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: Disable -Werror when error attribute generates warnings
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
X-List-Received-Date: Sun, 03 Jan 2010 16:46:23 -0000

On Sat, Jan 02, 2010 at 03:37:38PM +0000, Colin Watson wrote:
> 
> 2010-01-02  Colin Watson  <cjwatson@ubuntu.com>
> 
> 	* include/grub/misc.h (GNUC_PREREQ): New macro.
>         (ATTRIBUTE_ERROR): New macro.
>         * include/grub/list.h (grub_bad_type_cast_real): Use
>         ATTRIBUTE_ERROR.

Looks fine.  Please remember to update copyright year in misc.h.

-- 
Robert Millan

  "Be the change you want to see in the world" -- Gandhi


