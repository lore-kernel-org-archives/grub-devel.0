Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JJ3R3-0004sn-HX
	for mharc-grub-devel@gnu.org; Sun, 27 Jan 2008 04:04:17 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JJ3R1-0004rL-Kz
	for grub-devel@gnu.org; Sun, 27 Jan 2008 04:04:15 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JJ3R0-0004qu-JS
	for grub-devel@gnu.org; Sun, 27 Jan 2008 04:04:14 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JJ3R0-0004qk-02
	for grub-devel@gnu.org; Sun, 27 Jan 2008 04:04:14 -0500
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1JJ3Qz-0004A3-Ga
	for grub-devel@gnu.org; Sun, 27 Jan 2008 04:04:13 -0500
Received: from [192.168.10.6] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1JJ3Qt-00052u-Qw
	for grub-devel@gnu.org; Sun, 27 Jan 2008 10:04:08 +0100
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1JJ3PN-0003Qo-LL
	for grub-devel@gnu.org; Sun, 27 Jan 2008 10:02:33 +0100
Date: Sun, 27 Jan 2008 10:02:33 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080127090233.GC11381@thorin>
References: <20080126232811.19279.49191.stgit@dv.roinet.com>
	<20080126232823.19279.25498.stgit@dv.roinet.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20080126232823.19279.25498.stgit@dv.roinet.com>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [PATCH 3/3] Work around "CLAIM failed" on PowerMac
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
X-List-Received-Date: Sun, 27 Jan 2008 09:04:16 -0000

On Sat, Jan 26, 2008 at 06:28:23PM -0500, Pavel Roskin wrote:
> -  return ALIGN_UP(_end, GRUB_MOD_ALIGN);
> +  return ALIGN_UP(_end + GRUB_MOD_GAP, GRUB_MOD_ALIGN);

Did you check if the requirement is just a bigger alignment rather than
a gap?

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What use is a phone call… if you are unable to speak?
(as seen on /.)


