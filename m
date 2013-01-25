Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1TygBP-0007QF-AJ
	for mharc-grub-devel@gnu.org; Fri, 25 Jan 2013 05:06:51 -0500
Received: from eggs.gnu.org ([208.118.235.92]:37632)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1TygBF-0007P8-Hi
	for grub-devel@gnu.org; Fri, 25 Jan 2013 05:06:49 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1TygB7-0005wn-AH
	for grub-devel@gnu.org; Fri, 25 Jan 2013 05:06:41 -0500
Received: from mail-ia0-x229.google.com ([2607:f8b0:4001:c02::229]:55913)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1TygB7-0005wj-6B
	for grub-devel@gnu.org; Fri, 25 Jan 2013 05:06:33 -0500
Received: by mail-ia0-f169.google.com with SMTP id j5so321270iaf.28
	for <grub-devel@gnu.org>; Fri, 25 Jan 2013 02:06:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:x-received:in-reply-to:references:date:message-id
	:subject:from:to:content-type:content-transfer-encoding;
	bh=KZ0QuRImJXUbSkebV9I+eyyJKTx69Oi/5EzmKBhX6ps=;
	b=cqzdaV6YerkRmBtxZtOcAYjveB9UP4KiJxEPBKIhYIhD/MXsuC841C64rtxJNv0g95
	p+0zNbFhY16JO+sGWeHdtdKGnoOMx8FuOLDbsEs3u61t11kU1sfxXXyEh+iv0Jj8+eWF
	JEl5k0sUuW4WFTs9cGo4MKpo9bdjn5WsHZY5sUXqJ7n3BQeOIvW1nWlwbzvoMJDNBNtI
	aehEYwQaOxK4KhYm1PqPgUvrO08Jigca3JHUhNTOiB4tTmdwXK/nYBDBVOKpuIeplvrz
	auhr/SA6rWBI3gFaPeob5DtKI6zSyejJHz0UGI908JynyBNbFyqMEe3RNRJB5a4K9qPI
	7PIA==
MIME-Version: 1.0
X-Received: by 10.50.33.178 with SMTP id s18mr3511035igi.100.1359108392333;
	Fri, 25 Jan 2013 02:06:32 -0800 (PST)
Received: by 10.64.81.109 with HTTP; Fri, 25 Jan 2013 02:06:32 -0800 (PST)
In-Reply-To: <5102455D.30206@gmail.com>
References: <20120927214211.GS2289@earth.li> <20121011002145.GV2289@earth.li>
	<20121012221805.GB2289@earth.li> <50FC6F50.9040507@gmail.com>
	<20130125051241.GP27908@earth.li>
	<CAA91j0V=JZ54bmo8XDWBb4wN7dbzXOG9SRJHZenFV2Mm0s91LA@mail.gmail.com>
	<5102455D.30206@gmail.com>
Date: Fri, 25 Jan 2013 14:06:32 +0400
Message-ID: <CAA91j0UtR2ggwXWrhS_G5g6ah2rs5sJYzNtjQJkOHeUBZcza=g@mail.gmail.com>
Subject: Re: [PATCH] Add testpci command (v4)
From: Andrey Borzenkov <arvidjaar@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-7
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:4001:c02::229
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
X-List-Received-Date: Fri, 25 Jan 2013 10:06:49 -0000

On Fri, Jan 25, 2013 at 12:42 PM, Vladimir '=F6-coder/phcoder'
Serbinenko <phcoder@gmail.com> wrote:
> On 25.01.2013 06:22, Andrey Borzenkov wrote:
>
>> Does not "testpci" without parameters always return TRUE?
>>
>
> No, it tests for presence of PCI bus. This is actually a potentially
> useful functionality.


Ah, OK. In this case documentation should mention it. Otherwise it is
not clear what it does.

