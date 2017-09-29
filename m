Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1dy1kY-0003cq-72
	for mharc-grub-devel@gnu.org; Fri, 29 Sep 2017 16:19:06 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:56206)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dunlapg@gmail.com>) id 1dxxJB-000130-A2
	for grub-devel@gnu.org; Fri, 29 Sep 2017 11:34:35 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dunlapg@gmail.com>) id 1dxxJA-0005Fc-IB
	for grub-devel@gnu.org; Fri, 29 Sep 2017 11:34:33 -0400
Received: from mail-qt0-x241.google.com ([2607:f8b0:400d:c0d::241]:46792)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <dunlapg@gmail.com>) id 1dxxJA-0005FG-Dv
	for grub-devel@gnu.org; Fri, 29 Sep 2017 11:34:32 -0400
Received: by mail-qt0-x241.google.com with SMTP id s18so10965qta.3
	for <grub-devel@gnu.org>; Fri, 29 Sep 2017 08:34:31 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:sender:in-reply-to:references:from:date:message-id
	:subject:to:cc:content-transfer-encoding;
	bh=alL3QW0+PPl1O6KspJjX6AGBiKHcNuGPpF2WqEPOndU=;
	b=HjVGrsZDqQFb6rxCMifMTdPZOWdIzmI9bN5ACmXN68qbIOVZKa/X7Ejdaw6pPbLNLU
	X0hsHPkaxvevx38rVEpstSMfxUEuD2PATTEfd4C43JEj25cQVdr7zh0ILrWzdGSWgcbg
	3shWG3FBr44SvV7g4yptoj0B6iFnOhd7ZSgn9p0TAva46564fP729/GD5q4mBqTKClK3
	sW32pbSf3XcxPqqMRVsRIGA2Zo94yhjpdl+LxpXIRFVV3sudHGDpb7dMOfHdZPZElJIQ
	3DucE9kniTnwAu3oIN//IrXJ6I/or4dnbzToSLaErUv5tmjjxFFX821/zUYjAOu6fHEZ
	7zKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:sender:in-reply-to:references:from
	:date:message-id:subject:to:cc:content-transfer-encoding;
	bh=alL3QW0+PPl1O6KspJjX6AGBiKHcNuGPpF2WqEPOndU=;
	b=c+fMavtxjeL3C/XF7GReYPFNUek/2g5E24pJvsFkSwmL+Z9jEYUY1UWP+aGpOOWyDY
	24tfwNDcml4tj9GuQwCug232VmcbuE7icxkfNvhh6fpC/9QEkuAgc3VPyIYkO48BMIWE
	jbT+/fTYfKoegGPVxG3VRHmNbD6kDwcr1UgGNXBeWjeUswYDYHCD8eSZRJztZpCWAr0b
	fhD//bEIwnsl896tvE+4R1rWcCfDK/NYUVrmtPOJYu+A5MYQ57wuw/Q/H0PNJQH0YaZn
	jYvvW7WGaJMD3NtWqzrQmjZ4l787ekW3ECIEnV1c9L/JJXLQqJA4M13MsiTKuAXwKAxO
	ShEw==
X-Gm-Message-State: AMCzsaW7Ui6TaVfwpbVr0KBRGdzVlJOrJgTULJ1TsWJOg6hR4yqz5Lfs
	oaEyFfEnzKdhZwqztEZEJ/O0gvN/L2CbUTH/PPxsMw==
X-Google-Smtp-Source: AOwi7QBXNPvHr+QL+Z3wvbCbwxXblWJwl+fWmq/+Vdc1Rdptrie0fVMUMf3e7i/KVj4YAVdQ7jfqhRONENYGmrTPCxk=
X-Received: by 10.200.63.42 with SMTP id c39mr6910742qtk.277.1506699270644;
	Fri, 29 Sep 2017 08:34:30 -0700 (PDT)
MIME-Version: 1.0
Sender: dunlapg@gmail.com
Received: by 10.55.102.84 with HTTP; Fri, 29 Sep 2017 08:34:30 -0700 (PDT)
In-Reply-To: <20170929152439.iibhzqtwfmqi4yx2@dhcp-3-128.uk.xensource.com>
References: <11dda1ae-5b70-41fe-a592-39750a74e5d7@suse.com>
	<20170929152439.iibhzqtwfmqi4yx2@dhcp-3-128.uk.xensource.com>
From: George Dunlap <dunlapg@umich.edu>
Date: Fri, 29 Sep 2017 16:34:30 +0100
X-Google-Sender-Auth: psb-vCx0hJvJrYLdaFap4FMsLPE
Message-ID: <CAFLBxZZUpsi3PTUegE21iXEa1a07UgZcTYqCmv3RxKEmiCvvqA@mail.gmail.com>
Subject: Re: [Xen-devel] Xen PVH support in grub2
To: =?UTF-8?Q?Roger_Pau_Monn=C3=A9?= <roger.pau@citrix.com>
Cc: Juergen Gross <jgross@suse.com>,
	The development of GNU GRUB <grub-devel@gnu.org>, 
	Daniel Kiper <daniel.kiper@oracle.com>,
	xen-devel <xen-devel@lists.xenproject.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2607:f8b0:400d:c0d::241
X-Mailman-Approved-At: Fri, 29 Sep 2017 16:19:04 -0400
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 29 Sep 2017 15:34:36 -0000

On Fri, Sep 29, 2017 at 4:24 PM, Roger Pau Monn=C3=A9 <roger.pau@citrix.com=
> wrote:
> On Fri, Sep 29, 2017 at 02:46:53PM +0000, Juergen Gross wrote:
>> I'm thinking about to add support for Xen PVH guests to grub2.
>>
>> Basically I see two options how to do it:
>>
>> a) add PVH support to current grub.xen (both, 32- and 64-bit), in
>>    order to use the same grub binary for either pv-domains or
>>    pvh-domains
>> b) create a new variant grub.xenpvh capable only to boot pvh-domains
>>
>> Are there any preferences which way to go?
>
> IMHO, it should be possible to create a grub binary that can be loaded
> in PVH mode but that's not tied to a specific bitness. Let's avoid
> having a grub32 and grub64, that's not needed at all for PVH.

Oh, right -- yeah, a single binary that can do both is definitely
worth having a separate binary from the PV one.

 -george

