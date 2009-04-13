Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LtN8Q-0006wY-2T
	for mharc-grub-devel@gnu.org; Mon, 13 Apr 2009 10:27:42 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LtN8P-0006w8-7W
	for grub-devel@gnu.org; Mon, 13 Apr 2009 10:27:41 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LtN8K-0006to-HA
	for grub-devel@gnu.org; Mon, 13 Apr 2009 10:27:40 -0400
Received: from [199.232.76.173] (port=40421 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LtN8K-0006ti-Cc
	for grub-devel@gnu.org; Mon, 13 Apr 2009 10:27:36 -0400
Received: from aybabtu.com ([69.60.117.155]:38952)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1LtN8K-0006A9-1v
	for grub-devel@gnu.org; Mon, 13 Apr 2009 10:27:36 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>)
	id 1LtMws-00037n-K4; Mon, 13 Apr 2009 16:15:47 +0200
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>)
	id 1LtN8G-0005jg-SU; Mon, 13 Apr 2009 16:27:32 +0200
Date: Mon, 13 Apr 2009 16:27:32 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20090413142732.GF12170@thorin>
References: <ca0f59980904070731q619d324fg5a3b50880fc3734e@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <ca0f59980904070731q619d324fg5a3b50880fc3734e@mail.gmail.com>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Cc: "Yoshinori K. Okuji" <okuji@enbug.org>
Subject: Re: [PATCH] LUA script engine for grub2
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
X-List-Received-Date: Mon, 13 Apr 2009 14:27:41 -0000

On Tue, Apr 07, 2009 at 10:31:44PM +0800, Bean wrote:
> Hi,
> 
> This patch integrate the LUA script engine to grub2.

Hi,

I don't have any opinion for or against using LUA, but note that we need
approval from Marco or Okuji before we can integrate external code.

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


