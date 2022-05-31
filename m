Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nw3wd-0005Z2-1v
	for mharc-grub-devel@gnu.org; Tue, 31 May 2022 11:38:07 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:35928)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefan@agner.ch>) id 1nw3wZ-0005X0-VT
 for grub-devel@gnu.org; Tue, 31 May 2022 11:38:04 -0400
Received: from mail.kmu-office.ch ([2a02:418:6a02::a2]:57894)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefan@agner.ch>) id 1nw3wX-00066n-QT
 for grub-devel@gnu.org; Tue, 31 May 2022 11:38:03 -0400
Received: from webmail.kmu-office.ch (unknown [IPv6:2a02:418:6a02::a3])
 by mail.kmu-office.ch (Postfix) with ESMTPSA id 5CE505C2C53;
 Tue, 31 May 2022 17:37:58 +0200 (CEST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=agner.ch; s=dkim;
 t=1654011478;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=Bn44B+K3zXofY2wLNk6Lny3wjvs+CpWyNjPXXF02njk=;
 b=s7MWbHPfHUaItjhBdUewNmpp2KeaH6a/bJPDz7DPC0MradDd7iZdcI6k1ADrKKcFWcDlHA
 Janu4ywnSLxKZsHTr9TNEw+/THDXQUWPYj3vZWIM+Jr/10Jg4FdUNaR4Oi3v2P5G+8+0FD
 GwYZdI/TiL0EpLLB8cVMwojeD6svmmo=
MIME-Version: 1.0
Date: Tue, 31 May 2022 17:37:58 +0200
From: Stefan Agner <stefan@agner.ch>
To: Daniel Kiper <dkiper@net-space.pl>
Cc: grub-devel@gnu.org, xypron.glpk@gmx.de, leif@nuviainc.com
Subject: Re: [PATCH v3] efidisk: pass buffers with higher alignment
In-Reply-To: <20220526152718.gnoysmhnli7tvpfy@tomti.i.net-space.pl>
References: <a1824bf4790962bb3ff820fac95bf38611637cc6.1652864329.git.stefan@agner.ch>
 <c0965e06f4a5503b40f596dc2244dbdb@agner.ch>
 <20220526152718.gnoysmhnli7tvpfy@tomti.i.net-space.pl>
Message-ID: <bef9d1f9cc3f5a192905fbd186950dab@agner.ch>
X-Sender: stefan@agner.ch
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2a02:418:6a02::a2; envelope-from=stefan@agner.ch;
 helo=mail.kmu-office.ch
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, SPF_HELO_PASS=-0.001,
 SPF_PASS=-0.001, T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 31 May 2022 15:38:05 -0000

On 2022-05-26 17:27, Daniel Kiper wrote:
> Hey,
> 
> On Thu, May 19, 2022 at 09:36:41AM +0200, Stefan Agner wrote:
>> On 2022-05-18 10:59, Stefan Agner wrote:
>> > Some devices report a IoAlign value of 2, however seem to require a
>> > buffer with higher alignment.
>>
>> After releasing Home Assistant OS 8.0 publicly, some systems still
>> refuse to boot even with this patch applied. See bug reports collected
>> in this issue:
>> https://github.com/home-assistant/operating-system/issues/1912
>>
>> At least in one instance using block size alignment helped. I am going
>> to change to block size aligned unconditionally, and see how that
>> behaves in wider deployment.
> 
> Any updates here? I would be more than happy to get this fixed.

Sorry for the delay.

I've included that patch in HAOS 8.1, and all of the previously reported
boot issues have been resolved. At this point, I am not aware of a
single boot failure caused by GRUB2 (from our analytics, we have
estimated 3k running on native x86-64 machines and about 14k on virtual
x86-64 machines).

I'll post a v4 of the patch soon.

--
Stefan

