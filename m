Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MeTgo-0001J2-QH
	for mharc-grub-devel@gnu.org; Fri, 21 Aug 2009 08:57:54 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MeTgn-0001IE-6N
	for grub-devel@gnu.org; Fri, 21 Aug 2009 08:57:53 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MeTgi-0001Cr-CY
	for grub-devel@gnu.org; Fri, 21 Aug 2009 08:57:52 -0400
Received: from [199.232.76.173] (port=33732 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MeTgi-0001Ce-2m
	for grub-devel@gnu.org; Fri, 21 Aug 2009 08:57:48 -0400
Received: from mail-bw0-f222.google.com ([209.85.218.222]:35440)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MeTgh-0005yM-Gx
	for grub-devel@gnu.org; Fri, 21 Aug 2009 08:57:47 -0400
Received: by bwz22 with SMTP id 22so573519bwz.42
	for <grub-devel@gnu.org>; Fri, 21 Aug 2009 05:57:46 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=j53Hh4UcTDVOW58LxEzr2OjR17VKsWJ6tHpb+zLA77Q=;
	b=YhwmpRICgejFc8ObUDi0eVP5DVEIkiR19hhyz+bSrVV0rJnHC4vwZJqBG6TYb2wkDV
	E9xIJzLFb+kQFoOzq8QGIo1ffkLxgc57ZtDf18a+yvL+dCsl0ODh6rkSXjZlp2vgSdZd
	V93ENoLAm/P7B1YyLsPqBPiwkAv7zRJFlLy0o=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=CETA9WD3wudFKKEtXyZHOrbAU6jeVevHE78JGBPqEBB/jAW7ATID/tfi1ExpuZ4Ytp
	rAIqoFlR8/8OUDZrHt6amLvlB4jF3ZYWdobRevq7iZBMcVkzfTLzAeqJdbzgGKrCjrqS
	qg98SORykBiXLlrZEQfCPNSlAVxOj64bhGIoc=
MIME-Version: 1.0
Received: by 10.204.34.199 with SMTP id m7mr914582bkd.48.1250859465820; Fri, 
	21 Aug 2009 05:57:45 -0700 (PDT)
In-Reply-To: <20090817134956.GM32551@thorin>
References: <d7ead6de0908161151w45621c35p6a6d6e1c69d21019@mail.gmail.com>
	<20090817134956.GM32551@thorin>
Date: Fri, 21 Aug 2009 14:57:45 +0200
Message-ID: <d7ead6de0908210557x2c15ed3dm725e36fec5d28943@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH 2/2] "auto" keyword in gfxmode and gfxpayload 
	specification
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
X-List-Received-Date: Fri, 21 Aug 2009 12:57:53 -0000

On Mon, Aug 17, 2009 at 3:49 PM, Robert Millan<rmh@aybabtu.com> wrote:
>
>
> Please could you include a description on what this does?
>
when gfxmode=auto the driver is allowed to pick best mode in its
opinion among the modes appropriate for the task. This is needed
because
1) drivers may be limited to only few modes and it may happen that
none of supported modes is in usual list of modes to be checked.
2) driver may know more about connected peripherics and e.g. prefer
1280x800 if it's native resolution of flat panel.



-- 
Regards
Vladimir 'phcoder' Serbinenko

Personal git repository: http://repo.or.cz/w/grub2/phcoder.git


