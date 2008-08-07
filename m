Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KR6bC-0004J9-7J
	for mharc-grub-devel@gnu.org; Thu, 07 Aug 2008 10:36:18 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KR6bA-0004IS-A9
	for grub-devel@gnu.org; Thu, 07 Aug 2008 10:36:16 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KR6b8-0004Hf-Gk
	for grub-devel@gnu.org; Thu, 07 Aug 2008 10:36:15 -0400
Received: from [199.232.76.173] (port=33357 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KR6b8-0004Hb-Df
	for grub-devel@gnu.org; Thu, 07 Aug 2008 10:36:14 -0400
Received: from aybabtu.com ([69.60.117.155]:44783)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1KR6b7-0000wd-J1
	for grub-devel@gnu.org; Thu, 07 Aug 2008 10:36:13 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.69) (envelope-from <rmh@aybabtu.com>) id 1KR6Tc-00048Y-QJ
	for grub-devel@gnu.org; Thu, 07 Aug 2008 16:28:29 +0200
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1KR6a2-0006S0-Iu
	for grub-devel@gnu.org; Thu, 07 Aug 2008 16:35:06 +0200
Date: Thu, 7 Aug 2008 16:35:06 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080807143506.GA16062@thorin>
References: <20080807123934.GA11577@thorin> <489AEE76.4020801@coresystems.de>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <489AEE76.4020801@coresystems.de>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: equivalent of cvsignore?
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
X-List-Received-Date: Thu, 07 Aug 2008 14:36:16 -0000

On Thu, Aug 07, 2008 at 02:45:42PM +0200, Stefan Reinauer wrote:
> You need to do this via the svn property svn:ignore. See
> http://svnbook.red-bean.com/nightly/de/svn.advanced.props.html

Thanks, this did the trick.

For the record, when adding new files the magic is:

  svn propedit svn:ignore .

then commit as usual (. will be registered as a modified file).

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


