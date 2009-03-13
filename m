Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LiD7v-00027Q-8S
	for mharc-grub-devel@gnu.org; Fri, 13 Mar 2009 15:33:03 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LiD7t-000277-Ay
	for grub-devel@gnu.org; Fri, 13 Mar 2009 15:33:01 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LiD7o-00026c-RR
	for grub-devel@gnu.org; Fri, 13 Mar 2009 15:33:01 -0400
Received: from [199.232.76.173] (port=42247 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LiD7o-00026X-Km
	for grub-devel@gnu.org; Fri, 13 Mar 2009 15:32:56 -0400
Received: from aybabtu.com ([69.60.117.155]:37326)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1LiD7o-0000ym-7t
	for grub-devel@gnu.org; Fri, 13 Mar 2009 15:32:56 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1LiCzH-0008OI-MX
	for grub-devel@gnu.org; Fri, 13 Mar 2009 20:24:11 +0100
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1LiD7Z-0004Wn-91
	for grub-devel@gnu.org; Fri, 13 Mar 2009 20:32:41 +0100
Date: Fri, 13 Mar 2009 20:32:41 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20090313193241.GF17068@thorin>
References: <499056F4.6000800@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <499056F4.6000800@gmail.com>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: Bugfix: directories: not reported as such on case-insensitive fs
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
X-List-Received-Date: Fri, 13 Mar 2009 19:33:01 -0000

On Mon, Feb 09, 2009 at 05:16:52PM +0100, phcoder wrote:
> -      if (filetype == GRUB_FSHELP_DIR)
> +      if ((filetype & GRUB_FSHELP_TYPE_MASK) == GRUB_FSHELP_DIR)

Uhm actually I don't understand why you need a mask for this.  filetype is
an enum, which we define ourselves.  What's the root of the problem?

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


