Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1N4iRH-0001OE-Fy
	for mharc-grub-devel@gnu.org; Sun, 01 Nov 2009 16:58:19 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1N4iRF-0001O1-Qg
	for grub-devel@gnu.org; Sun, 01 Nov 2009 16:58:17 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1N4iRB-0001NZ-Ca
	for grub-devel@gnu.org; Sun, 01 Nov 2009 16:58:17 -0500
Received: from [199.232.76.173] (port=54289 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1N4iRB-0001NW-5J
	for grub-devel@gnu.org; Sun, 01 Nov 2009 16:58:13 -0500
Received: from xvm-190-8.ghst.net ([217.70.190.8]:34173 helo=aybabtu.com)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1N4iRA-0005oB-Oy
	for grub-devel@gnu.org; Sun, 01 Nov 2009 16:58:12 -0500
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1N4iR4-0004SX-R1
	for grub-devel@gnu.org; Sun, 01 Nov 2009 22:58:07 +0100
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1N4iR7-0002le-BW
	for grub-devel@gnu.org; Sun, 01 Nov 2009 22:58:09 +0100
Date: Sun, 1 Nov 2009 22:58:09 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20091101215809.GA10489@thorin>
References: <d019d53c0911011054w24c3b28au8ab2e54fc85e28c2@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <d019d53c0911011054w24c3b28au8ab2e54fc85e28c2@mail.gmail.com>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: On grub_strchr implementation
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
X-List-Received-Date: Sun, 01 Nov 2009 21:58:18 -0000

On Mon, Nov 02, 2009 at 12:24:33AM +0530, BVK wrote:
> hi,
> 
> 
> As per http://www.opengroup.org/onlinepubs/009695399/functions/strchr.html
> strchr method should consider '\0' as part of the string, which means,
> strchr should return '\0' character position when it is passed as the
> character to look for.
> 
> I believe, grub_strchr is intended to mimic standard strchr semantics,
> but its implementation doesn't confrom the above requirement.  Same
> goes for grub_strrchr function too.  Attached is the patch to fix both
> of these.

Thanks.

But you also added a check for NULL dereference.  Is that also required by
the standard?

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


