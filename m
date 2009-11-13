Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1N8rCs-00082m-PN
	for mharc-grub-devel@gnu.org; Fri, 13 Nov 2009 03:08:34 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1N8rCp-00082W-Tt
	for grub-devel@gnu.org; Fri, 13 Nov 2009 03:08:31 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1N8rCl-00081v-9f
	for grub-devel@gnu.org; Fri, 13 Nov 2009 03:08:31 -0500
Received: from [199.232.76.173] (port=57476 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1N8rCl-00081s-4n
	for grub-devel@gnu.org; Fri, 13 Nov 2009 03:08:27 -0500
Received: from mx20.gnu.org ([199.232.41.8]:30303)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <shaposhnik@gmail.com>)
	id 1N8rCk-0002uF-Jt
	for grub-devel@gnu.org; Fri, 13 Nov 2009 03:08:26 -0500
Received: from mail-yw0-f194.google.com ([209.85.211.194])
	by mx20.gnu.org with esmtp (Exim 4.60)
	(envelope-from <shaposhnik@gmail.com>) id 1N8rCj-0002uW-Lh
	for grub-devel@gnu.org; Fri, 13 Nov 2009 03:08:25 -0500
Received: by ywh32 with SMTP id 32so3085617ywh.14
	for <grub-devel@gnu.org>; Fri, 13 Nov 2009 00:08:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:sender:received:in-reply-to
	:references:date:x-google-sender-auth:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	bh=d2tI8W8SVJCa19I9eEiG95Snmu9n0SUf6f5/fGyQRxA=;
	b=a3GJW2EdrlOUEuow6S5f0DqoTvAJiCsN7NScsLLqKnErvb0BdW3Ql15ZrcaVSNRHdY
	M4lY/Gk5E8LYccYj9Ew4DW+0PwQMlKrDh2+bkd7B1im59Ug24EkCyBj7f371pqubshyv
	K3ePUtzSndTQQz/pHPj5jz2I1GVg+N7Piu74U=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:sender:in-reply-to:references:date
	:x-google-sender-auth:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	b=owHhlcVaRurd2im0UL9f9BlR8O5hJMiu1r3FaqTu5dc9IJBXZq8Fvi/AkaLQrIOVkH
	Z4Le+q2NdiB4bKquV9ptgGMU1ExwupdpLFEJIg8mutWGbptoiq1ib6rMFjdFigbV6gp4
	Wg/gWG/PXdbqz2Jc7hX/XY7yTN97a1RaIDgM4=
MIME-Version: 1.0
Sender: shaposhnik@gmail.com
Received: by 10.150.108.32 with SMTP id g32mr7166075ybc.244.1258099704458; 
	Fri, 13 Nov 2009 00:08:24 -0800 (PST)
In-Reply-To: <20091112103856.GA27359@thorin>
References: <e763acc10911101938h131a1a0p7e4a9714e6d8d511@mail.gmail.com>
	<20091112103856.GA27359@thorin>
Date: Fri, 13 Nov 2009 00:08:24 -0800
X-Google-Sender-Auth: 23b2d7f616139d29
Message-ID: <e763acc10911130008u42bf8c08wb39a5967af34e4ee@mail.gmail.com>
From: Roman Shaposhnik <roman@shaposhnik.org>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by mx20.gnu.org: GNU/Linux 2.6 (newer, 2)
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: Roadmap for LUA support in GRUB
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
X-List-Received-Date: Fri, 13 Nov 2009 08:08:32 -0000

On Thu, Nov 12, 2009 at 2:38 AM, Robert Millan <rmh@aybabtu.com> wrote:
> First of all, there's no license problem. =A0We usually write our own cod=
e, but
> when we have specific reasons to import it from another project, any lice=
nse
> that is compatible with GPL (v3 and later) would be considered suitable.

Aha! So the Lua license really is a red herring here..

> However, we only import code from external projects when there's an impor=
tant
> reason to do so. =A0For example, we imported LZMA code because we needed =
the
> best compression around, and we didn't want to reinvent the wheel. =A0In =
the
> specific case of LUA, this compromise didn't make sense to us since we al=
ready
> had a scripting engine.

...the real reason seems to be that you don't really believe in Lua as a pr=
imary
scripting language for GRUB, correct?

IOW, the inclusion of Lua was more of a fluke than a deliberate
decision of investing
in a different scripting engine.

This is not a value judgment -- just an attempt to figure things out.
Personally I'm really
excited about Lua. I see that a lot folks share my opinion (I can't
wait to see Lua as
a scripting engine for NetBSD kernel, for example) and I thought that
GRUB project
was among these folks.

Thanks,
Roman.


