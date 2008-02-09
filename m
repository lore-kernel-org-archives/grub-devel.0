Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JNdR3-0000Si-6D
	for mharc-grub-devel@gnu.org; Fri, 08 Feb 2008 19:19:13 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JNdR1-0000Oc-Bk
	for grub-devel@gnu.org; Fri, 08 Feb 2008 19:19:11 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JNdQx-0000GK-Qs
	for grub-devel@gnu.org; Fri, 08 Feb 2008 19:19:10 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JNdQx-0000G6-Ia
	for grub-devel@gnu.org; Fri, 08 Feb 2008 19:19:07 -0500
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1JNdQx-0005jy-Dk
	for grub-devel@gnu.org; Fri, 08 Feb 2008 19:19:07 -0500
Received: from [192.168.10.6] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1JNdQv-0007yh-Id
	for grub-devel@gnu.org; Sat, 09 Feb 2008 01:19:06 +0100
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1JNdPA-00058f-8r
	for grub-devel@gnu.org; Sat, 09 Feb 2008 01:17:16 +0100
Date: Sat, 9 Feb 2008 01:17:16 +0100
From: Robert Millan <rmh@aybabtu.com>
To: grub-devel@gnu.org
Message-ID: <20080209001716.GA19605@thorin>
References: <20080208212900.GA30078@thorin>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20080208212900.GA30078@thorin>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [PATCH] manpages for everything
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
X-List-Received-Date: Sat, 09 Feb 2008 00:19:11 -0000

On Fri, Feb 08, 2008 at 10:29:00PM +0100, Robert Millan wrote:
> +	  $(HELP2MAN) --no-info $(builddir)/$$file > $(DESTDIR)$(mandir)/$$dest.1; \

I think I missed --section here.  Possibly other options as well. --source=FSF ?

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What use is a phone call… if you are unable to speak?
(as seen on /.)


