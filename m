Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MbWWJ-0006Qn-3U
	for mharc-grub-devel@gnu.org; Thu, 13 Aug 2009 05:22:51 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MbWWG-0006QZ-Rl
	for grub-devel@gnu.org; Thu, 13 Aug 2009 05:22:48 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MbWWB-0006Q5-JK
	for Grub-devel@gnu.org; Thu, 13 Aug 2009 05:22:47 -0400
Received: from [199.232.76.173] (port=44824 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MbWWB-0006Pw-EY
	for Grub-devel@gnu.org; Thu, 13 Aug 2009 05:22:43 -0400
Received: from wa-out-1112.google.com ([209.85.146.176]:23791)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bakshi12@gmail.com>) id 1MbWWA-0001pv-RB
	for Grub-devel@gnu.org; Thu, 13 Aug 2009 05:22:43 -0400
Received: by wa-out-1112.google.com with SMTP id n7so108195wag.26
	for <Grub-devel@gnu.org>; Thu, 13 Aug 2009 02:22:41 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:date:message-id:subject
	:from:to:content-type:content-transfer-encoding;
	bh=uVJh+WX0+HnkzQSwAXGDDzqEJk59ckkCF99aD9ntWKY=;
	b=sHmo3cAUh52i1LnVZ+03Z/vtRosutBTLYBPq5bLEPLS1g3CwoP5kzyowJDpe40UGfa
	J5BfdQiGvQ670SQAwEibfL/QDXMqmgOCsR/ZvZr5W3c9ldrAIVhmGl4DG8awK749kvpd
	wYmpQTTAiNRfbk8/dHAtpqwsJQBXH1WuMSrEc=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	b=khnTtKgjL7nrSwrddRPnMmNDX5bi3wzpDkTw4CbR9F/UkHazycVYnpQI94Kp858PSH
	2MErNWrSQOM57nXgCp2vEEs0Ei9UCf8s/5s86BeDNYUBZtrdGnnzSF7Ttn3URyk/g6Le
	72apddYOVoHAeXeF5ja7fo+Ig+jnsFBrHA8+E=
MIME-Version: 1.0
Received: by 10.115.132.34 with SMTP id j34mr904154wan.84.1250155359099; Thu, 
	13 Aug 2009 02:22:39 -0700 (PDT)
Date: Thu, 13 Aug 2009 14:52:39 +0530
Message-ID: <5277f7fa0908130222n6ee42751q340718c4bc844bee@mail.gmail.com>
From: "J.Bakshi" <bakshi12@gmail.com>
To: Grub-devel@gnu.org
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Cc: 
Subject: A GOOD NEWS abt Gparted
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
X-List-Received-Date: Thu, 13 Aug 2009 09:22:49 -0000

Dear list,

You might recall I have asked here to call gparted from grub2. And
Peter Cros pointed out  it was not possible as initrd of gparted does
not support loopback mounting. [
http://www.mail-archive.com/grub-devel@gnu.org/msg11942.html ]

I discussed this issue with the gparted group along with all the
feedback I have collected from you. And Here Is The Good news :-)  Now
gparted developer modify their code to support the lopback mount. I
have not tested it yet as I can't download the file but here is all
our discussion

http://gparted-forum.surf4.info/viewtopic.php?pid=21222#p21222

Thanks.


