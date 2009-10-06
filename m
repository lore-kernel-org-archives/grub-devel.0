Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Mv2hj-0004we-Ut
	for mharc-grub-devel@gnu.org; Tue, 06 Oct 2009 01:35:20 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Mv2hh-0004vo-Fi
	for grub-devel@gnu.org; Tue, 06 Oct 2009 01:35:17 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Mv2hc-0004tW-Ta
	for grub-devel@gnu.org; Tue, 06 Oct 2009 01:35:17 -0400
Received: from [199.232.76.173] (port=43071 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Mv2hc-0004tR-7B
	for grub-devel@gnu.org; Tue, 06 Oct 2009 01:35:12 -0400
Received: from mail-pz0-f181.google.com ([209.85.222.181]:44497)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1Mv2hb-0002TV-Rv
	for grub-devel@gnu.org; Tue, 06 Oct 2009 01:35:12 -0400
Received: by pzk11 with SMTP id 11so2133449pzk.14
	for <grub-devel@gnu.org>; Mon, 05 Oct 2009 22:35:11 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type;
	bh=oDur4y2JQhTX2xZ1842kM8+Vr2eVQVbz4cRP2gtKGqA=;
	b=toF4wzfpJmnyLwwSPqtvj9j/qWdHR2VJX6nEbsTfnVCcgdEu70F3ZZJKreUoYVrII9
	X2TJ95QM0ycF+H3D0ZDLCO+oTxno52ba4fs3w+k16+9riB0dqSVL47U93yR8q2RY1ZuX
	F3w+y+3mMftokNeWEkGJsAg/J1m/ns7HEmS2A=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=ENVffT3gnsAeE1guHmhlBYkM+O6ffYu+T5MSE9zhHcOstOgpGPSIWwxTvGSz6ip6FQ
	7lLdwDPVYJtNUJyZn1xFHl1+pX2eXJBOBBJLXoj09hNqgY5xUt1seCtoSwYRX7Ui21j3
	awQsGgCRX3H2T5YuoEOkYx7SiAVnw7DD/G2DE=
MIME-Version: 1.0
Received: by 10.141.18.6 with SMTP id v6mr117748rvi.148.1254807311015; Mon, 05 
	Oct 2009 22:35:11 -0700 (PDT)
In-Reply-To: <2e59e6970910051052le012f22i35fbe8b06c778a69@mail.gmail.com>
References: <ca0f59980909161355h35df69a8ra32ccc3b4b06a41f@mail.gmail.com>
	<2e59e6970910040906o4cd536bancb2655c7301d69ec@mail.gmail.com>
	<ca0f59980910040916x6b7dff4ewb0d7d46a0975a36a@mail.gmail.com>
	<ca0f59980910041305r5a5a7a37r34d67bdbcff3b1a@mail.gmail.com>
	<ca0f59980910041316j5fe482aej1e05ef1a154ee4f2@mail.gmail.com>
	<a5d587fb0910041520p5de4c426k7261e9b91066702d@mail.gmail.com>
	<ca0f59980910042145p4c491601v6dfc5d4ec182732c@mail.gmail.com>
	<a5d587fb0910050207k7a2b0529l7ca61b3923179c78@mail.gmail.com>
	<ca0f59980910050335i1b74a8dcn551073708acb675d@mail.gmail.com>
	<2e59e6970910051052le012f22i35fbe8b06c778a69@mail.gmail.com>
Date: Tue, 6 Oct 2009 13:35:10 +0800
Message-ID: <ca0f59980910052235u6f077bb8w25b8f84e33b0cfd3@mail.gmail.com>
From: Bean <bean123ch@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [GITGRUB] New menu interface (implementation)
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
X-List-Received-Date: Tue, 06 Oct 2009 05:35:18 -0000

On Tue, Oct 6, 2009 at 1:52 AM, richardvoigt@gmail.com
<richardvoigt@gmail.com> wrote:
>> Perhaps the naming of margin_* property is a little misleading,
>> perhaps I can rename them distance_* to remind it they're used as
>> fixed distance to borders of parent.
>
> That's undoubtedly the problem.
>
> For example, Motif uses the term "attach" to achieve fixed distance
> from the edge of the parent (or from a sibling component).
>
> See e.g. http://www.cs.cf.ac.uk/Dave/X_lecture/node8.html

Hi,

Oh, attach is a better name, thanks for the tip.

-- 
Bean

gitgrub home: http://github.com/grub/grub/
my fork page: http://github.com/bean123/grub/


