Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Mdhjt-0004QM-NS
	for mharc-grub-devel@gnu.org; Wed, 19 Aug 2009 05:45:53 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Mdhjr-0004Pc-Gz
	for grub-devel@gnu.org; Wed, 19 Aug 2009 05:45:51 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Mdhjm-0004Nn-CE
	for grub-devel@gnu.org; Wed, 19 Aug 2009 05:45:50 -0400
Received: from [199.232.76.173] (port=33663 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Mdhjm-0004Ng-6C
	for grub-devel@gnu.org; Wed, 19 Aug 2009 05:45:46 -0400
Received: from mail-fx0-f226.google.com ([209.85.220.226]:55172)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1Mdhjl-0001Kd-C7
	for grub-devel@gnu.org; Wed, 19 Aug 2009 05:45:45 -0400
Received: by fxm26 with SMTP id 26so3300967fxm.42
	for <grub-devel@gnu.org>; Wed, 19 Aug 2009 02:45:44 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=oV85mRhVsGi0gH/gFCDHxMztw7lB8pMJcAjGinPIyFw=;
	b=Tph4jICf4JdXgImdcBBapxINNuVkzi3bw6vBQhYIsIMLSTRgjmPRKUltvQ4VjUMtpq
	YW1pVaQj+V+0eE2fhlPeZt0aOJ3sMQrxFUAZRVHfCfsOTGVplqv4ApXsWiZFOv5G63hV
	mPDsyMYYETI9OAHlIbIEflRNm6yDO92cg6rxQ=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=QsFp66nguYu7uZmtcX/a4w+2fLo8C2AmGreM78kEdG/swzMIORwBlp+isS6YZBLiuX
	ICrqdL5WWvyEB/42Yjr+mNg3ppyLB6eXKhTb88NT3lPxzhJ9eArnzKcalSiE4rd3JM4J
	+06wHTPN2tgLlxSreQ+VRqv+uoJ4hRr2i5KZE=
MIME-Version: 1.0
Received: by 10.204.161.197 with SMTP id s5mr4757527bkx.8.1250675143856; Wed, 
	19 Aug 2009 02:45:43 -0700 (PDT)
In-Reply-To: <ca0f59980908190205w3dbbe42eva9a13c6836663a8b@mail.gmail.com>
References: <ca0f59980908190205w3dbbe42eva9a13c6836663a8b@mail.gmail.com>
Date: Wed, 19 Aug 2009 11:45:43 +0200
Message-ID: <d7ead6de0908190245p111497d3j4edb5e108ffbb01f@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [RFC] Redesign of the menu system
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
X-List-Received-Date: Wed, 19 Aug 2009 09:45:51 -0000

On Wed, Aug 19, 2009 at 11:05 AM, Bean<bean123ch@gmail.com> wrote:
> Hi,
>
> Currently, the menu system is a little unorganized and difficult to
> extend. My goal of the redesign are:
>
> Modular
> Split code into small modules, each module implement a specific
> function, modules uses predefined interface to call each other.
I'm ok with using predefined interfaces but splitting between .mods
may be not beneficial since normal.mod isn't size-critical. But I'm ok
with just compiling code-independent parts into the same module
>
> Extensible
> The core of the menu system is components, which can be extended
> easily. Components can be written in C or lua.
>
> Configurable
> The menu system can be configured easily by end users. The layout of
> screen can be configured with xml file, while the window styles is
> configured with css file. Interface are exported to C and lua so that
> you can configure the menu system dynamically.
I don't like the idea of xml or css. For xnu device tree I designed my
own format but then I saw that the whole idea of loading file for
configuring grub behaviour is fundamentally flawed. Environment
variables are already present, modifiable from shell and easy to use.
To have level or tree-like model you can use '.' as a name separator
it will make the system uniform with current FreeBSD booting.
>
> I suggest reorganize the menu system based on four layers:
>
>
> Windows layer
> The windows layer build on top of display layer, it implement windows
> creation and manipulation. The windows layer uses css to configure the
> look and feel of windows, it also handle the difference between text
> mode and graphics mode so that components can be written regardless of
> the underlying display system.
>
> Component layer
> This is the core of menu system. This layer implements the logic of
> gui components, and rely on the windows layer or display layer for the
> actual rendering.
>
> Menu layer
> This is the lop layer. The layer is actually quite simple, it creates
> the components based on xml and link the various parts together.
>
Doesn't gfxmenu in Collin's patches already have a similar system?
Additionally your proposed abstractions are visually-oriented. It's ok
for them to be so in menu_text and gfxmenu but these are the only 2
menus of this kind (they can be extensible, sure). In future we're
likely to have other types of menus like dumb terminal menu or voice
menu.
> --
> Bean
>
> gitgrub home: http://github.com/grub/grub/
> my fork page: http://github.com/bean123/grub/
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>



-- 
Regards
Vladimir 'phcoder' Serbinenko

Personal git repository: http://repo.or.cz/w/grub2/phcoder.git


