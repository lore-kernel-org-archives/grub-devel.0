Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NCVIt-0001Ju-QZ
	for mharc-grub-devel@gnu.org; Mon, 23 Nov 2009 04:33:51 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NCVIr-0001JT-GN
	for grub-devel@gnu.org; Mon, 23 Nov 2009 04:33:49 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NCVIm-0001Ii-6x
	for grub-devel@gnu.org; Mon, 23 Nov 2009 04:33:48 -0500
Received: from [199.232.76.173] (port=51694 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NCVIm-0001If-1V
	for grub-devel@gnu.org; Mon, 23 Nov 2009 04:33:44 -0500
Received: from xvm-190-8.ghst.net ([217.70.190.8]:59586 helo=aybabtu.com)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1NCVIl-0000Qt-MX
	for grub-devel@gnu.org; Mon, 23 Nov 2009 04:33:43 -0500
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1NCVIk-0000er-48
	for grub-devel@gnu.org; Mon, 23 Nov 2009 10:33:42 +0100
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1NCVIj-0006hf-Jn
	for grub-devel@gnu.org; Mon, 23 Nov 2009 10:33:41 +0100
Date: Mon, 23 Nov 2009 10:33:41 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Message-ID: <20091123093341.GB25694@thorin>
References: <20091123004418.GA14340@pina.cat> <4B09E31C.7070207@gmail.com>
	<4B09E80C.7010605@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <4B09E80C.7010605@gmail.com>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: [ISSUE SOLVED] Re: bazaar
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
X-List-Received-Date: Mon, 23 Nov 2009 09:33:49 -0000

On Mon, Nov 23, 2009 at 02:40:28AM +0100, Vladimir 'φ-coder/phcoder' Serbinenko wrote:
> I managed to unmerge our mainstream by using raw revid (visible with bzr
> log -n0 --show-ids) by
> bzr branch -r revid:<..revid..> mainline mainline-real
> If you comitted recently please check if nothing is missing
> Carles: check your locations in
> .bzr/branch/branch.conf

Thanks Vladimir.  Btw, there's also "bzr uncommit".

Carles, can you explain the sequence of commands you used for this to happen?
I think I told you yesterday not to use "bzr push", and I can't think of
another way that would lead to this.

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


