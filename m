Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MZfbx-0007pd-Ae
	for mharc-grub-devel@gnu.org; Sat, 08 Aug 2009 02:41:01 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MZfbv-0007ol-DH
	for grub-devel@gnu.org; Sat, 08 Aug 2009 02:40:59 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MZfbq-0007la-Ao
	for grub-devel@gnu.org; Sat, 08 Aug 2009 02:40:58 -0400
Received: from [199.232.76.173] (port=39520 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MZfbq-0007lW-80
	for grub-devel@gnu.org; Sat, 08 Aug 2009 02:40:54 -0400
Received: from moutng.kundenserver.de ([212.227.126.177]:54402)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <fzielcke@z-51.de>) id 1MZfbp-0000sU-KX
	for grub-devel@gnu.org; Sat, 08 Aug 2009 02:40:54 -0400
Received: from [85.180.53.154] (e180053154.adsl.alicedsl.de [85.180.53.154])
	by mrelayeu.kundenserver.de (node=mreu1) with ESMTP (Nemesis)
	id 0MKv1o-1MZfbo3Ae9-000pQn; Sat, 08 Aug 2009 08:40:52 +0200
From: Felix Zielcke <fzielcke@z-51.de>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <1249713327.32418.0.camel@mj>
References: <1249551551.3663.7.camel@fz.local>
	<20090807113928.GM6695@thorin>  <1249646572.3592.10.camel@fz.local>
	<1249649867.3592.11.camel@fz.local>  <1249708335.28996.21.camel@mj>
	<1249709780.3537.14.camel@fz.local>  <1249710565.28996.43.camel@mj>
	<1249711483.3537.16.camel@fz.local>  <1249713327.32418.0.camel@mj>
Content-Type: text/plain
Date: Sat, 08 Aug 2009 08:41:52 +0200
Message-Id: <1249713712.3537.17.camel@fz.local>
Mime-Version: 1.0
X-Mailer: Evolution 2.27.5 
Content-Transfer-Encoding: 7bit
X-Provags-ID: V01U2FsdGVkX1/U99v5tnFFGzP3EcisJDt/gy8/uAWCM0N7qT1
	pOQF40NWx/ohDMBeCi9UafysPcmfap7k8MlJJnEIuOuzRXrUAo
	1um8n2wHZEGH/KWF6G5Ew==
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [PATCH] move functionality of font_path() directly to
 util/grub-mkconfig.in and prefer unicode.pf2 over ascii.pf2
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
X-List-Received-Date: Sat, 08 Aug 2009 06:40:59 -0000

Am Samstag, den 08.08.2009, 02:35 -0400 schrieb Pavel Roskin:
> On Sat, 2009-08-08 at 08:04 +0200, Felix Zielcke wrote:
> 
> > > I think it would be more natural to let the user specify the full path
> > > to the file.  Setting LANG=C seems unneeded in this case.  After all,
> > > it's the user's choice, and we cannot examine the font file to check
> > > which characters it has.
> > 
> > Ok here's a new one.
> 
> Looks good to me.
> 

Ok commited with style changed.

-- 
Felix Zielcke
Proud Debian Maintainer



