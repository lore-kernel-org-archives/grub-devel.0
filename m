Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MZNrf-00025c-Gq
	for mharc-grub-devel@gnu.org; Fri, 07 Aug 2009 07:44:03 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MZNrY-00023o-Tm
	for grub-devel@gnu.org; Fri, 07 Aug 2009 07:43:57 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MZNrR-00022F-C6
	for grub-devel@gnu.org; Fri, 07 Aug 2009 07:43:53 -0400
Received: from [199.232.76.173] (port=36853 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MZNrP-00021y-HP
	for grub-devel@gnu.org; Fri, 07 Aug 2009 07:43:47 -0400
Received: from xvm-190-8.ghst.net ([217.70.190.8]:51379 helo=aybabtu.com)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1MZNrP-0006IA-5A
	for grub-devel@gnu.org; Fri, 07 Aug 2009 07:43:47 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1MZNrN-0004kd-Ld
	for grub-devel@gnu.org; Fri, 07 Aug 2009 13:43:45 +0200
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1MZNrM-0001tl-Mp
	for grub-devel@gnu.org; Fri, 07 Aug 2009 13:43:44 +0200
Date: Fri, 7 Aug 2009 13:43:44 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20090807114344.GO6695@thorin>
References: <20090802232422.GA23320@thorin> <20090804192715.GA14820@thorin>
	<d7ead6de0908041309v888c2ael39c9e51906a1083@mail.gmail.com>
	<4A791A24.8050602@t-online.de> <20090807105810.GB6695@thorin>
	<a5d587fb0908070417q34d885f2sd47182ea5c782322@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <a5d587fb0908070417q34d885f2sd47182ea5c782322@mail.gmail.com>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: [PATCH] ntldr support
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
X-List-Received-Date: Fri, 07 Aug 2009 11:43:58 -0000

On Fri, Aug 07, 2009 at 01:17:30PM +0200, Michal Suchanek wrote:
> 
> ntldr is a boot loader like any other and it needs its configuration
> and support files to work. Without them it fails (not sure how) but
> that is not unexpected.

I tend to agree, but in this particular case, it's conceivable that Microsoft
didn't expect anyone to do this, and therefore neglected to provide a graceful
response.

Could anyone test it and report how this behaves?

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


