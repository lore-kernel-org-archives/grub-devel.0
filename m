Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1XwPrs-0008Bv-32
	for mharc-grub-devel@gnu.org; Thu, 04 Dec 2014 01:26:24 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:39540)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1XwPrp-00089N-Rx
	for grub-devel@gnu.org; Thu, 04 Dec 2014 01:26:22 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1XwPro-0006qQ-St
	for grub-devel@gnu.org; Thu, 04 Dec 2014 01:26:21 -0500
Received: from mail-qg0-x22d.google.com ([2607:f8b0:400d:c04::22d]:54982)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1XwPro-0006qM-Ld
	for grub-devel@gnu.org; Thu, 04 Dec 2014 01:26:20 -0500
Received: by mail-qg0-f45.google.com with SMTP id f51so12167619qge.18
	for <grub-devel@gnu.org>; Wed, 03 Dec 2014 22:26:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:cc:content-type;
	bh=yQbVnKaCT4aQ93OwaJNV1doHKOvSZm76eytfMQw8B9k=;
	b=eQyZ8cmiyTGnfflKoTudaCrUcIFU1Hl1/T056EvGRMzOQiRTkMLkvx38kQ0qCHWsed
	cfJsDMRrDVkQ6IQCYhErsnvJTYT/rRdAD8/MFQIVXFauSHahK3nKJCKBkDRMXA2tCdk6
	ET2IqWizmICMvwF4CRO1igedwIY5a04nF9nGp+3A8q1vc52npItgn9Buz43jZ2dneWG5
	eqAgHrAuffdscv4yvUtf+csn++sZkeOvj0juEVkuCLa1BlZ981rap0XDIEk0HDT2qqxe
	YB6z9iAyZ+kkhUKwDbN+EUxBQzFHjrvrZ4KuMB7toNIWvJoozkocGHzno0v3qUrQhFr9
	iCtg==
MIME-Version: 1.0
X-Received: by 10.140.35.231 with SMTP id n94mr14194410qgn.17.1417674380165;
	Wed, 03 Dec 2014 22:26:20 -0800 (PST)
Received: by 10.140.225.197 with HTTP; Wed, 3 Dec 2014 22:26:20 -0800 (PST)
In-Reply-To: <CAODAU+pwi-xztoqw-o-1Oi_FXibi=0D5apXyw6uRSRcdeWq8WQ@mail.gmail.com>
References: <CAODAU+pn9LOJV=j+QmgqzytZY8wmWxRQwJ_y1ToV_3bQnSO5iA@mail.gmail.com>
	<CAODAU+rMwEDi8w9M0GWEs9gf41hWrFSQsqYmv1LW-hON-xdQdg@mail.gmail.com>
	<CAA91j0WGnEXuMYePjNXr9pFGwxdvjewTFYZhHUkfYGBfwiKuNA@mail.gmail.com>
	<CAODAU+r4jxMv_CVgG+muyFqMZLkdSgr46L6gJgOr9zy1mcMgTw@mail.gmail.com>
	<CAA91j0XCUF62U0bBb2+Ki_jN73Hq87WhE=VXZRMdA-aiMXRJQQ@mail.gmail.com>
	<CAODAU+qMbqkeK3qZSHqH8jQ7yfAps3KwbQSWtEBbypu=O-19LQ@mail.gmail.com>
	<CF1979BC-8B07-46FF-B718-36FF3C6D7CDA@snowmoose.com>
	<CAODAU+qn6PBvbQkt5ixG09KDYoxNgNXiiC_HtKtUm=dQEJdKXQ@mail.gmail.com>
	<CAODAU+pwi-xztoqw-o-1Oi_FXibi=0D5apXyw6uRSRcdeWq8WQ@mail.gmail.com>
Date: Thu, 4 Dec 2014 09:26:20 +0300
Message-ID: <CAA91j0XLPdEj61GFXLgz+SS6RwwrGJwgTSHYyGpsLJxgHDNLaA@mail.gmail.com>
Subject: Re: Autopilot, a module for remotely doing things
From: Andrei Borzenkov <arvidjaar@gmail.com>
To: Brugnara Daniele <daniele@brugnara.me>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:400d:c04::22d
Cc: Alan Perry <aperry@snowmoose.com>,
	The development of GNU GRUB <grub-devel@gnu.org>
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 04 Dec 2014 06:26:23 -0000

On Wed, Dec 3, 2014 at 11:34 PM, Brugnara Daniele <daniele@brugnara.me> wrote:
> I think I've found the problem. I'm in virtualbox and no compatible cards
> are found. I'll try with a real pc with a real nic and I'll let you know my
> progress.

Are you on legacy BIOS? GRUB does not have hardware NIC drivers; it
relies on networking support provided by platform firmware. In case of
legacy BIOS the only network stack is PXE and it is available only
when grub was booted via PXE.

> Daniele.
>
> On Wed Dec 03 2014 at 9:03:05 PM Brugnara Daniele <daniele@brugnara.me>
> wrote:
>>
>> Do I have to initialize the network or grub does it self? I suppose that
>> calling net_ls_cards something should be printed out but this is not true in
>> my case.
>> FOR_NET_CARDS macro doesn't output any cards.
>> In the source code, I've found that there is a function
>> grub_net_card_register and for what I have understood, this should be called
>> somewhere. I think that this is done by the modules: efinet, emunet, ofnet,
>> ubootnet and pxe. I'm trying to insmod-ding ofnet but with no fortune.
>> If I'm doing something stupid, please tell me. I don't want to waste your
>> time.
>>
>> Thanks.
>>
>>
>>
>>
>> On Wed Dec 03 2014 at 7:03:19 PM Alan Perry <aperry@snowmoose.com> wrote:
>>>
>>>
>>>
>>> > On Dec 3, 2014, at 9:00 AM, Brugnara Daniele <daniele@brugnara.me>
>>> > wrote:
>>> >
>>> > source (http,http://192.168.1.70:1273)/
>>> > source (http:http://192.168.1.70:1273)/
>>> > source (http,192.168.1.70,1273)/
>>> > source (http:192.168.1.70:1273:/)
>>> > [...]
>>> >
>>> >
>>>
>>> The syntax for a net device is (<protocol>, <server>).  <protocol> in
>>> your case would be 'http'.  <server> would be 192.168.1.170. The http module
>>> is hard-coded to use port 80.
>>>
>>> I am in the process of extending the syntax to allow the port to be
>>> specified (with syntax (<protocol>, <server>, <port>)). Working through a
>>> bug in my code.
>>>
>>> alan
>>>
>

